#include "../../include/grand_host_voice.h"
static std::atomic<int> sTagTourHud[4];
extern "C" void Port_TagTourHudState(int team,int member,int owner,int cpu_match){sTagTourHud[0].store(team);sTagTourHud[1].store(member);sTagTourHud[2].store(owner);sTagTourHud[3].store(cpu_match);}
#include "../../include/tag_tournament_view.h"
extern "C" int Port_Beta8CostumeIdentity(int,int);
static SDL_GPUTexture *ms_art(int,bool);
static std::atomic<unsigned> sTtBracketSequence{0};
static std::atomic<int> sTtBracketWords[sizeof(TTBracketView)/sizeof(int)];
extern "C" void Port_TagTourBracketPublish(const TTBracketView*v){
 sTtBracketSequence.fetch_add(1,std::memory_order_acq_rel);int w[sizeof(*v)/4];memcpy(w,v,sizeof(*v));
 for(unsigned i=0;i<sizeof(*v)/4;i++)sTtBracketWords[i].store(w[i],std::memory_order_relaxed);
 sTtBracketSequence.fetch_add(1,std::memory_order_release);
}
static bool tournament_bracket_snapshot(TTBracketView&v){
 for(int n=0;n<3;n++){unsigned seq=sTtBracketSequence.load(std::memory_order_acquire);if(seq&1)continue;int w[sizeof(v)/4];for(unsigned i=0;i<sizeof(v)/4;i++)w[i]=sTtBracketWords[i].load(std::memory_order_relaxed);if(seq==sTtBracketSequence.load(std::memory_order_acquire)){memcpy(&v,w,sizeof(v));return true;}}return false;
}
#include "mod_world_tournament_scene.inc"
static SDL_SpinLock sBigVoiceLock=0;
static Uint64 sBigVoiceStarted=0;
static int sBigVoiceLine=0;
static char sBigVoiceText[512]={};
static std::atomic<int> sBigVoiceState{0};

extern "C" void Port_BigTournamentCue(int line,const char *text) {
    SDL_LockSpinlock(&sBigVoiceLock);
    sBigVoiceStarted=SDL_GetTicks();
    sBigVoiceLine=line;
    SDL_strlcpy(sBigVoiceText,text?text:"",sizeof(sBigVoiceText));
    SDL_UnlockSpinlock(&sBigVoiceLock);
}
extern "C" void Port_BigTournamentVoiceState(int state) {sBigVoiceState.store(state);}
struct BigVoice {
    int line;
    Uint64 elapsed;
    char text[512];
    bool host() const {return line>=0x7d && line<=0x9e;}
};
static BigVoice big_voice() {
    BigVoice cue{};
    SDL_LockSpinlock(&sBigVoiceLock);
    cue.line=sBigVoiceLine;
    cue.elapsed=SDL_GetTicks()-sBigVoiceStarted;
    SDL_strlcpy(cue.text,sBigVoiceText,sizeof(cue.text));
    SDL_UnlockSpinlock(&sBigVoiceLock);
    return cue;
}

extern "C" int Port_BigTournamentHostEnabled() {
    const char *dir = getenv("BT3_ESENCIA_TOUR_BIG");
    return dir && *dir && Port_TagTourActive() && Port_TagTourConfig(2) == 1;
}

static SDL_GPUTexture *big_tournament_plate() {
    static auto *island=tournament_art(getenv("BT3_ESENCIA_TOUR_BIG"),"arena-island");
    return island;
}

static void big_tournament_background(ImDrawList *draw,ImVec2 screen) {
    auto *island=big_tournament_plate();
    if(!island)return;
    draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)island),ImVec2(0,0),screen);
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    const float time=(float)ImGui::GetTime();
    const char *dir=getenv("BT3_ESENCIA_TOUR_BIG");
    if(motion){
        static auto *atmosphere=tournament_art(dir,"island-atmosphere");
        static auto *clouds=tournament_art(dir,"island-clouds");
        if(atmosphere){
            const int frame=(int)(time*16.f)%24;
            const float u=(frame%6)/6.f,v=(frame/6)*.25f;
            draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)atmosphere),
                ImVec2(0,screen.y*(315.f/941.f)),ImVec2(screen.x,screen.y*(658.f/941.f)),
                ImVec2(u,v),ImVec2(u+1.f/6.f,v+.25f));
        }
        if(clouds){
            const auto tex=ImTextureRef((ImTextureID)(intptr_t)clouds);
            for(int i=0;i<2;i++){
                const float u=SDL_fmodf(time*(.008f+.002f*i)+.59f*i,1.36f)-.34f;
                const float y=(.020f+.056f*i)*screen.y;
                draw->AddImage(tex,ImVec2(u*screen.x,y),ImVec2((u+.34f)*screen.x,y+.072f*screen.y),
                    ImVec2(0,0),ImVec2(1,1),IM_COL32(255,255,255,172));
            }
        }
    }
    draw->AddRectFilledMultiColor(ImVec2(0,0),screen,IM_COL32(16,24,44,116),
        IM_COL32(16,24,44,12),IM_COL32(16,24,44,16),IM_COL32(16,24,44,48));
}

// Share the footer edge with the renderer. Cover a fractional last row
// under the gold rule, since ImGui scissors truncate to whole pixels.
static float tournamentFooterTop(float height){
    return height-21.f*(height/448.f);
}
static ImVec2 tournamentHostClip(ImVec2 size){
    return ImVec2(size.x,SDL_ceilf(tournamentFooterTop(size.y)));
}
static float tournamentHostLeft(float screenWidth,float center,float width){
    return SDL_min(screenWidth*center-width*.5f,screenWidth-width);
}

static void big_tournament_host(ImDrawList *draw, ImVec2 screen) {
    if (!Port_BigTournamentHostEnabled()) return;
    const char *dir = getenv("BT3_ESENCIA_TOUR_BIG");
    auto *smoothIdle=guide_use(GUIDE_BIG).get(0,[&]{return tournament_art(dir,"host-idle-96");});
    auto *smoothSpeech=guide_use(GUIDE_BIG).get(1,[&]{return tournament_art(dir,"host-speech-96");});
    const bool smooth=smoothIdle && smoothSpeech;
    auto *idle=smooth?smoothIdle:guide_use(GUIDE_BIG).get(2,[&]{return tournament_art(dir,"host-idle");});
    auto *speech=smooth?smoothSpeech:guide_use(GUIDE_BIG).get(3,[&]{return tournament_art(dir,"host-speech");});
    const auto cue=big_voice();
    const int voice=sBigVoiceState.load();
    const bool speaking=cue.host() && cue.elapsed>=35 && voice!=0 && voice!=5;
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    const unsigned count=smooth?96:24, fps=smooth?60:24, columns=smooth?12:8, rows=count/columns;
    // Both loops meet at the neutral pose. Finish the current gesture when the line ends.
    const auto pose=hostPose(GV_GRAND,speaking,motion,count,fps);
    auto *texture=pose.gesture && speech?speech:idle;
    if(!texture)return;
    const unsigned frame=pose.frame;
    const bool island=big_tournament_plate()!=nullptr;
    const float height=SDL_min(screen.y*(island?.84f:.46f),screen.x*.47f);
    const float width=height*(256.f/376.f);
    const float x=tournamentHostLeft(screen.x,island?.848f:.875f,width);
    const float y=island?screen.y*.355f:screen.y*.45f;
    if(island) draw->PushClipRect(ImVec2(0,0),tournamentHostClip(screen),true);
    const ImVec2 uvMin(float(frame % columns)/columns,float(frame/columns)/rows);
    const ImVec2 uvMax(uvMin.x + 1.f/columns, uvMin.y + 1.f/rows);
    draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)texture),
                   ImVec2(x,y), ImVec2(x+width,y+height), uvMin, uvMax);
    if(smooth)guideLips(GV_GRAND,draw,{x,y},{x+width,y+height},frame,motion && speaking,pose.gesture,pose.gesture?lipgrand1:lipgrand0);
    if(island) draw->PopClipRect();
}

static const char *big_tournament_caption_text(const BigVoice &cue,bool spanish) {
    if(cue.line==0x7a)return spanish?"¿Quién va a participar?":"Who will be entering?";
    if(!spanish && cue.text[0])return cue.text;
    if(cue.line==0x7d)return "¡Ja, ja! ¡Ya va a empezar mi Gran Torneo de Artes Marciales!";
    static const char *host[]={
        "¿Podrán sobrevivir a estos combates tan intensos?",
        "¡Vamos con la segunda ronda!",
        "¡Vamos, empecemos! ¡Tengo cosas que hacer!",
        "¡Adelante! ¡Hiaaa!",
        "¡Tercera ronda!",
        "Todavía te falta entrenamiento para vencer a los demás… ¡Ja, ja!",
        "Luego firmaré autógrafos. Un regalito para mis admiradores.",
        "¿Cómo? ¿¡Ya estamos en semifinales!?",
        "Ay, no… Tengo que pensar en algo, ¡y rápido!",
        "C-como no haga algo…",
        "L-la final…",
        "¡Ay, ay, mi estómago! ¡Y con las ganas que tenía de pelear!",
        "Oye, que yo… ¡Bua, ja, ja, ja!",
        "F-felicidades… ¡Ja, ja, ja!"
    };
    const int spoken=Grand_HostLine(cue.line);
    return spoken>=0x91 && spoken<=0x9e?host[spoken-0x91]:nullptr;
}

extern "C" int Port_BigTournamentUsesCaption(int line) {
    const auto cue=big_voice();
    return line==cue.line && (cue.host() || line==0x7d) && big_tournament_caption_text(cue,true)!=nullptr;
}

static void big_tournament_caption(ImDrawList *draw,ImVec2 screen,ImFont *font,bool spanish,bool draft=false) {
    const auto cue=big_voice();
    if((!cue.host() && cue.line!=0x7a && cue.line!=0x7d) || cue.elapsed<35) return;
    const char *line=big_tournament_caption_text(cue,spanish);
    if(!line)return;
    if(draft ? (cue.line!=0x7a || cue.elapsed>1840) :
        (cue.line==0x7a || (cue.elapsed>165 && (sBigVoiceState.load()==0 || sBigVoiceState.load()==5)))) return;
    tournament_dialogue(draw,screen,line,cue.host(),draft,.848f,.325f);
}

// The Gran Torneo title movie ends on 大. Its three brush movements
// keep the horizontal bar, left sweep and right sweep joined at any scale.
static void big_tournament_seal(ImDrawList *d,ImVec2 center,float radius,float seconds){
    // Three brush attacks followed by one continuous turn around the seal.
    struct Stroke { ImVec2 a,b,c; float attack,lift,weight,joined; };
    const Stroke strokes[]={
        {{-.67f,-.22f},{-.04f,-.16f},{.64f,-.29f},.001f,.66f,.103f,0.f},
        {{.05f,-.71f},{.10f,.20f},{-.61f,.62f},.751f,1.40f,.136f,0.f},
        {{.01f,-.14f},{.20f,.35f},{.65f,.56f},1.491f,2.18f,.124f,.12f}
    };
    auto sweep=[](float time,float start,float end){
        const float t=SDL_clamp((time-start)/(end-start),0.f,1.f);
        return t*(2.f-t);
    };
    for(const auto &stroke:strokes){
        if(seconds<stroke.attack)continue;
        const float progress=sweep(seconds,stroke.attack,stroke.lift);
        // The right sweep begins inside wet ink at the crossing. Start at its visible edge.
        const float t=stroke.joined+(1.f-stroke.joined)*progress;
        for(int i=0;i<=64 && t>0;++i){
            const float u=SDL_min(i/64.f,t),v=1-u;
            ImVec2 at(center.x+radius*(v*v*stroke.a.x+2*u*v*stroke.b.x+u*u*stroke.c.x),
                      center.y+radius*(v*v*stroke.a.y+2*u*v*stroke.b.y+u*u*stroke.c.y));
            const float width=radius*stroke.weight*(.77f+.35f*SDL_sinf(u*3.14159f));
            d->AddCircleFilled(at,width,IM_COL32(199,44,31,255),16);
            if(u==t)break;
        }
    }
    if(seconds>2.261f){
        const float ring=SDL_min((seconds-2.261f)/(3.90f-2.261f),1.f);
        constexpr int segments=96;
        const int whole=int(ring*segments);
        constexpr float tau=6.28318530718f;
        constexpr float top=-tau*.25f;
        for(int i=0;i<=whole && i<segments;++i){
            const float angle=top+(tau/segments)*i;
            d->PathLineTo(ImVec2(center.x+radius*SDL_cosf(angle),center.y+radius*SDL_sinf(angle)));
        }
        if(ring<1.f && ring*segments>whole){
            const float tip=top+tau*ring;
            d->PathLineTo(ImVec2(center.x+radius*SDL_cosf(tip),center.y+radius*SDL_sinf(tip)));
        }
        d->PathStroke(IM_COL32(199,44,31,255),radius*.075f,ring==1.f?ImDrawFlags_Closed:ImDrawFlags_None);
    }
}

extern "C" int Port_BigFanfareMs(void);
static float big_cue(float seconds,float begin,float end){
    const float t=SDL_clamp((seconds-begin)/(end-begin),0.f,1.f);
    return t*t*(3.f-2.f*t);
}

static void big_title(ImDrawList *d,ImVec2 s,ImFont *font,bool es,float reveal){
    if(reveal<=0.f)return;
    const float k=s.y/720.f;
    const char *title=es?"Gran Torneo de Mr. Satán":"Mr. Satan's Grand Tournament";
    float size=25*k;
    const float width=font->CalcTextSizeA(size,FLT_MAX,0,title).x;
    size*=SDL_min(1.f,s.x*.43f/width);
    const ImVec2 pos(76*k,(28+10*(1-reveal))*k);
    d->AddText(font,size,ImVec2(pos.x+k,pos.y+2*k),IM_COL32(21,16,27,int(228*reveal)),title);
    d->AddText(font,size,pos,IM_COL32(255,222,161,int(255*reveal)),title);
    d->AddLine(ImVec2(pos.x,pos.y+size+3*k),ImVec2(pos.x+76*k*reveal,pos.y+size+3*k),
               IM_COL32(244,169,78,int(210*reveal)),2*k);
}

static void big_tournament_opening(ImDrawList *d,ImVec2 s,bool es){
    const float k=s.y/720.f;
    const int audioMs=Port_BigFanfareMs();
    const float seconds=Port_Setting("mod_title_motion",1)?
        (audioMs>=0?audioMs*.001f:world_fanfare_time()):10.f;
    const float pullback=SDL_clamp((seconds-4.156f)/(9.326f-4.156f),0.f,1.f);
    const float travel=pullback*(1.f+pullback*(1.f-pullback));
    const float island=big_cue(seconds,4.65f,9.326f);
    const ImVec2 center(s.x*.5f+(44*k-s.x*.5f)*travel,s.y*.49f+(42*k-s.y*.49f)*travel);
    auto *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    if(island>0.f){
        big_tournament_background(d,s);
        big_tournament_host(d,s);
    }
    if(island<1.f)d->AddRectFilled(ImVec2(0,0),s,IM_COL32(249,227,184,int(255*(1.f-island))));
    const float rays=big_cue(seconds,4.156f,4.65f)*(1.f-big_cue(seconds,6.016f,8.416f));
    if(rays>0.f)world_sun_rays(d,center,s.y*.68f,rays);
    const float radius=s.y*.36f+(22*k-s.y*.36f)*travel;
    if(island>0.f)d->AddCircleFilled(center,radius*1.13f,IM_COL32(249,227,184,int(240*island)),48);
    // SDL supplies the playback sample in blocks. Lead the brush by the two
    // presentation frames measured between that sample and paint reaching the window.
    big_tournament_seal(d,center,radius,seconds+(audioMs>=0?2.f/60.f:0.f));
    big_title(d,s,font,es,big_cue(seconds,8.416f,9.326f));
    if(island>=1.f)big_tournament_caption(d,s,font,es);
}

static void big_individual_cards(ImDrawList *d, ImVec2 size, ImFont *font,const TTBracketView &bracket,bool es){
 const GrandGroupView &group=bracket.individual;
 const float k=size.y/720.f;
 const int cols=SDL_min(5,group.count),rows=(group.count+cols-1)/cols;
 const float left=22*k,top=112*k,w=size.x*.67f,pad=10*k,gap=5*k;
 const float cardW=(w-2*pad-(cols-1)*gap)/cols,cardH=(rows==1?185.f:147.f)*k;
 const float bottom=top+49*k+rows*(cardH+gap)+pad;
 d->AddRectFilled(ImVec2(left,top),ImVec2(left+w,bottom),IM_COL32(20,18,36,222),7*k);
 char heading[96];
 const bool result=bracket.sequence>=0x97 && bracket.sequence<=0x99;
 const bool versus=bracket.sequence>=1&&bracket.sequence<=0xb;
 static bool previousVersus=false;
 static float entered=0.f;
 if(versus&&!previousVersus)entered=(float)ImGui::GetTime();
 previousVersus=versus;
 const float intro=versus&&Port_Setting("mod_title_motion",1)?SDL_clamp(((float)ImGui::GetTime()-entered)*3.f,0.f,1.f):1.f;
 snprintf(heading,sizeof(heading),group.round==4?"One for all  /  Final":group.round==3?"One for all  /  Semifinal":
          (es?"One for all  /  Eliminatoria %d":"One for all  /  Qualifier %d"),group.group+1);
 if(versus)snprintf(heading,sizeof(heading),es?"Cara a cara  /  %d participantes":"Face-off  /  %d fighters",group.count);
 d->AddText(font,24*k,ImVec2(left+pad,top+8*k),IM_COL32(255,222,147,255),heading);
 for(int i=0;i<group.count;i++){
  const auto &fighter=group.fighter[i];
  ImVec2 at(left+pad+(i%cols)*(cardW+gap),top+48*k+(i/cols)*(cardH+gap));
  at.y+=(1.f-intro)*(1.f-intro)*(18.f+(i%cols)*4.f)*k;
  const bool won=result && group.winner==i;
  ultimate_match_card(d,font,at,cardW,cardH,k*(cols>3?.61f:.80f),fighter.character,fighter.costume,
                      won?IM_COL32(255,218,95,255):IM_COL32(138,205,223,255),true);
  if(result && group.winner>=0 && !won)d->AddRectFilled(at,ImVec2(at.x+cardW,at.y+cardH),IM_COL32(19,14,24,154),4*k);
 }
}

#include "mod_series_tournaments.inc"

static void tournament_bracket_draw(){
 TTBracketView v;if(!tournament_bracket_snapshot(v)||!v.active)return;
 const int series=Port_SeriesKind();
 if(series){series_bracket(v,series);return;}
 if(Port_WorldSceneEnabled()){world_scene(v);return;}
 if(Port_BigTournamentHostEnabled()){
  auto *d=ImGui::GetForegroundDrawList();const auto screen=ImGui::GetIO().DisplaySize;
  const bool es=Port_Setting("mod_language",1)==1,motion=Port_Setting("mod_title_motion",1)!=0;
  if(!sWorldBracket.load(std::memory_order_acquire)){
   const int openingMs=Port_BigFanfareMs();
   if(openingMs>=0 && openingMs<9800)big_tournament_opening(d,screen,es);
   else d->AddRectFilled(ImVec2(0,0),screen,IM_COL32(25,20,27,255));
   return;
  }
  if(TT_BracketIntro(v.sequence)){big_tournament_opening(d,screen,es);return;}
  if(world_rewards(v.sequence))return;
  auto *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
  big_tournament_background(d,screen);
  big_tournament_host(d,screen);
  const float k=screen.y/720.f;
  const ImVec2 crest(44*k,42*k);
  d->AddCircleFilled(crest,22*k*1.13f,IM_COL32(249,227,184,240),48);
  big_tournament_seal(d,crest,22*k,10.f);
  big_title(d,screen,font,es,1.f);
  static int priorSequence=-1;static float resultAt=0;
  if(world_result(v.sequence)){
   if(!world_result(priorSequence))resultAt=ImGui::GetTime();
   world_finale(d,screen,font,k,(float)ImGui::GetTime()-resultAt,es,
                v.sequence>=0xfb&&v.sequence<=0x131,v.sequence>=0x15f,motion);
  }else if(v.individual.count)big_individual_cards(d,screen,font,v,es);
  else tournament_match_focus(v,sWorldBracket.load(std::memory_order_acquire),d,screen,font,motion,es);
  priorSequence=v.sequence;
  big_tournament_caption(d,screen,font,es);
  return;
 }
 if(TT_BracketIntro(v.sequence))return;
 const int theme=Port_TagTourConfig(2);
 const bool world=theme==0;
 const bool big=theme==1;
 if(world&&world_result(v.sequence))return;
 constexpr ImU32 worldPanel=IM_COL32(18,11,28,247);
 constexpr ImU32 worldGold=IM_COL32(242,193,113,255);
 static int priorMatch=-99,priorMode=-99;static double begun=0;
 int motion=(v.flags&0x40)?1:(v.flags&0x20)?2:(v.sequence>=1&&v.sequence<=0xB)?3:0;
 if(v.match!=priorMatch||motion!=priorMode){begun=ImGui::GetTime();priorMatch=v.match;priorMode=motion;}
 float progress=SDL_clamp(float((ImGui::GetTime()-begun)/.75),0.f,1.f);
 float ease=progress*progress*(3.f-2.f*progress);
 auto*d=ImGui::GetForegroundDrawList();ImVec2 sz=ImGui::GetIO().DisplaySize;float k=sz.y/720.f,pad=20*k,top=100*k,span=sz.y*(world?.63f:.47f),right=big?sz.x*(Port_BigTournamentHostEnabled()&&big_tournament_plate()?.665f:.76f):sz.x-pad,col=(right-pad)/5.f,step=span/16.f;
 bool es=Port_Setting("mod_language",1)==1;auto*font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 ImU32 gold=world?worldGold:IM_COL32(255,207,78,255),cream=IM_COL32(255,243,215,255),muted=IM_COL32(185,165,161,220);
 auto text=[&](const char*t,float x,float y,float fs,ImU32 c,float fit){fs*=k;float w=font->CalcTextSizeA(fs,10000,0,t).x;if(w>fit&&w>0)fs*=fit/w;d->AddText(font,fs,ImVec2(x+k,y+k),IM_COL32(0,0,0,210),t);d->AddText(font,fs,ImVec2(x,y),c,t);};
 if(!big)d->AddRectFilledMultiColor(ImVec2(0,0),ImVec2(sz.x,top+span+27*k),IM_COL32(29,20,33,235),IM_COL32(39,24,38,220),IM_COL32(32,24,38,142),IM_COL32(32,24,38,168));
 if(big){
  if(Port_BigTournamentHostEnabled())big_tournament_background(d,sz);
  d->AddRectFilled(ImVec2(pad-7*k,10*k),ImVec2(right,76*k),IM_COL32(17,23,36,163),6*k);
  d->AddLine(ImVec2(pad,76*k),ImVec2(right,76*k),IM_COL32(234,170,77,200),k);
 }
 if(world){
  d->AddRectFilled(ImVec2(pad-8*k,12*k),ImVec2(right+8*k,top+span+27*k),worldPanel,6*k);
  d->AddRect(ImVec2(pad-8*k,12*k),ImVec2(right+8*k,top+span+27*k),IM_COL32(177,133,80,157),6*k);
 }
 const char *heading=world?(es?"TORNEO MUNDIAL":"WORLD TOURNAMENT"):
     big?(es?"GRAN TORNEO DE MR. SATÁN":"MR. SATAN'S GRAND TOURNAMENT"):
     (es?"TORNEO TAG TEAM":"TAG TEAM TOURNAMENT");
 text(heading,pad,20*k,27,gold,sz.x*.68f);
 if(big){big_tournament_host(d,sz);big_tournament_caption(d,sz,font,es);}
 char title[110];snprintf(title,sizeof(title),es?"Ronda %d  /  Combate %d":"Round %d  /  Match %d",v.round+1,v.match+1);text(title,pad,55*k,15,cream,sz.x*.5f);
 const char*labels[2][5]={{"Teams","Quarter-finals","Semi-finals","Final","Champion"},{"Equipos","Cuartos de final","Semifinales","Final","Campeón"}};
 for(int c=0;c<5;c++){
  const char *label=labels[es][c];
  if(world&&c<4){
   const char *roundLabels[2][4]={{"Round of 16","Quarter-finals","Semi-finals","Final"},{"Octavos de final","Cuartos de final","Semifinales","Final"}};
   label=roundLabels[es][c];
  }
  text(label,pad+c*col,top-24*k,12,c==v.round?gold:cream,col-12*k);
 }
 int nodes[5][16];for(auto&row:nodes)for(int&i:row)i=-1;for(int i=0;i<16;i++)nodes[0][i]=i;
 for(int c=1;c<5;c++){int start=c==1?0:c==2?8:c==3?12:14;for(int i=0;i<(16>>c);i++)nodes[c][i]=TT_BracketWinner(&v,start+i);}
 float width=col-24*k;
 auto card=[&](int e,float x,float cy,bool special){
  float h=step-2*k;bool known=e>=0&&e<17&&v.count[e]>0,lost=known&&(v.entry_flags[e]&2),current=known&&v.match>=0&&v.match<16&&(v.entrant[v.match][0]==e||v.entrant[v.match][1]==e);
  ImU32 border=current?gold:known&&v.human[e]?IM_COL32(105,211,246,230):IM_COL32(162,132,103,140);
  d->AddRectFilled(ImVec2(x,cy-h*.5f),ImVec2(x+width,cy+h*.5f),lost?IM_COL32(23,23,28,125):world?IM_COL32(48,24,64,248):IM_COL32(61,37,54,177),3*k);d->AddRect(ImVec2(x,cy-h*.5f),ImVec2(x+width,cy+h*.5f),border,3*k,0,current?1.5f*k:k*.7f);
  if(!known){text("...",x+width*.45f,cy-h*.44f,12,muted,width*.5f);return;}
  char n[16];snprintf(n,sizeof(n),"%d",v.team[e]+1);text(n,x+3*k,cy-h*.4f,11,lost?muted:cream,19*k);
  float chip=SDL_min(h-2*k,(width-24*k)/SDL_max(1,v.count[e]));
  for(int j=0;j<v.count[e]&&j<5;j++)if(auto*t=ms_art(Port_Beta8CostumeIdentity(v.character[e][j],v.costume[e][j]),false))d->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(x+23*k+j*chip,cy-chip*.5f),ImVec2(x+23*k+(j+1)*chip,cy+chip*.5f),ImVec2(0,0),ImVec2(1,1),lost?IM_COL32(180,180,180,95):IM_COL32(255,255,255,255));
  if(ImGui::IsMouseHoveringRect(ImVec2(x,cy-h*.5f),ImVec2(x+width,cy+h*.5f))){ImGui::BeginTooltip();ImGui::Text(es?"Equipo %d":"Team %d",v.team[e]+1);for(int j=0;j<v.count[e]&&j<5;j++)ImGui::TextUnformatted(Port_CharaName(v.character[e][j]));ImGui::EndTooltip();}
 };
 for(int c=0;c<5;c++){int n=16>>c;for(int i=0;i<n;i++){
  float y=top+(i+.5f)*span/n,x=pad+c*col;
  float reveal=world?1.f:SDL_clamp((float((ImGui::GetTime()-begun)*2.5)-c*.12f),0.f,1.f);
  float drawX=x-(1.f-reveal)*28*k;
  card(nodes[c][i],drawX,y,false);
  if(c<4){float nx=x+col,ny=top+((i/2)+.5f)*span/(n/2),joint=x+width+(col-width)*.5f;ImU32 line=nodes[c][i]>=0?IM_COL32(225,184,92,165):IM_COL32(149,130,124,95);d->AddLine(ImVec2(x+width,y),ImVec2(joint,y),line,k);d->AddLine(ImVec2(joint,y),ImVec2(joint,ny),line,k);d->AddLine(ImVec2(joint,ny),ImVec2(nx,ny),line,k);}
 }}
 /* The selected teams slide toward each other, then the winner advances
    along its own branch. No native single-character placeholder clips. */
 if(motion&&v.match>=0&&v.match<16){
  float cy=top+span*.5f,center=(pad+right)*.5f;
  float cw=SDL_min((right-pad)*.38f,430*k),ch=108*k;
  int left=v.entrant[v.match][0],right=v.entrant[v.match][1];
  float travel=(1.f-ease)*sz.x*.28f;
  auto focus=[&](int e,float x,float y,float scale){
   if(e<0||e>=17||v.count[e]<=0)return;
   float w=cw*scale,h=ch*scale;
   d->AddRectFilled(ImVec2(x,y-h*.5f),ImVec2(x+w,y+h*.5f),IM_COL32(39,23,42,243),8*k*scale);
   d->AddRect(ImVec2(x,y-h*.5f),ImVec2(x+w,y+h*.5f),gold,8*k*scale,0,2*k);
   char team[40];snprintf(team,sizeof(team),es?"EQUIPO %d":"TEAM %d",v.team[e]+1);
   text(team,x+12*k*scale,y-h*.5f+7*k*scale,18*scale,gold,w-24*k*scale);
   float chip=SDL_min(68*k*scale,(w-24*k*scale)/v.count[e]);
   float sx=x+(w-chip*v.count[e])*.5f;
   for(int j=0;j<v.count[e]&&j<5;j++)if(auto*t=ms_art(Port_Beta8CostumeIdentity(v.character[e][j],v.costume[e][j]),false))
    d->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(sx+j*chip,y-h*.5f+33*k*scale),ImVec2(sx+(j+1)*chip,y-h*.5f+33*k*scale+chip));
  };
  if(motion==2){int winner=TT_BracketWinner(&v,v.match);if(winner>=0){
   float start=winner==left?center-cw-35*k:center+35*k;
   float finish=pad+SDL_min(v.round+1,4)*col;
   float shrink=1.f-.73f*ease;
   focus(winner,start+(finish-start)*ease,cy,shrink);
  }}else{
   focus(left,center-cw-35*k-travel,cy,1.f);focus(right,center+35*k+travel,cy,1.f);
   text("VS",center-20*k,cy-18*k,29,gold,45*k);
  }
 }
 float bossY=top+span*.12f;card(16,pad+4*col,bossY,true);text(es?"Reto final":"Final challenge",pad+4*col,bossY-27*k,11,gold,width);
 if(v.match==15){int winner=TT_BracketWinner(&v,15);if(winner>=0){card(winner,pad+4*col,top+span*.8f,true);text(es?"¡Campeón del torneo!":"Tournament champion!",pad+4*col,top+span*.8f+16*k,12,gold,width);}}
 d->AddLine(ImVec2(pad,top+span+18*k),ImVec2(right,top+span+18*k),IM_COL32(224,178,75,150),k);
}

// Native tournament screens publish a compact visual context; no input/gameplay writes.
static std::atomic<unsigned> sTournamentView{0};
static std::atomic<Uint64> sTournamentStamp{0};
extern "C" void Port_TournamentFrame(int stage,int level,int cursor,int round){
 unsigned v=(unsigned)(stage&255)|((unsigned)(level&255)<<8)|((unsigned)(cursor&255)<<16)|((unsigned)(round&255)<<24);
 sTournamentStamp.store(SDL_GetTicks(),std::memory_order_release);
 sTournamentView.store(v,std::memory_order_release);
}
extern "C" int Port_TournamentActive(void){return (sTournamentView.load(std::memory_order_acquire)&255)!=0;}
static bool tournament_visible(){return Port_TournamentActive()&&SDL_GetTicks()-sTournamentStamp.load(std::memory_order_acquire)<150;}
static void tournament_draw(){
 if(sOpen||!tournament_visible())return;
 tournament_bracket_draw();
 unsigned v=sTournamentView.load(std::memory_order_acquire);int stage=v&255,round=(v>>24)&255;
 bool es=Port_Setting("mod_language",1)==1;ImVec2 screen=ImGui::GetIO().DisplaySize;float k=screen.y/448.f;
 ImDrawList *dl=ImGui::GetForegroundDrawList();float y=tournamentFooterTop(screen.y);
 dl->AddRectFilled(ImVec2(0,y),screen,IM_COL32(67,30,58,220));
 dl->AddLine(ImVec2(10*k,y),ImVec2(screen.x-10*k,y),IM_COL32(241,192,65,220),k);
 ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 auto label=[&](const char *t,float x,ImU32 colour,float fit){
  float fs=11*k;float w=font->CalcTextSizeA(fs,10000,0,t).x;if(w>fit)fs*=fit/w;
  dl->AddText(font,fs,ImVec2(x+k,y+6*k),IM_COL32(0,0,0,230),t);dl->AddText(font,fs,ImVec2(x,y+5*k),colour,t);
 };
 if(SDL_GPUTexture *brand=mod_brand_texture())dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)brand),ImVec2(8*k,y+2*k),ImVec2(62*k,screen.y-1*k));
 const bool world=Port_TagTourConfig(2)==0;
 float x=78*k,cy=y+11*k;
 dl->AddLine(ImVec2(x-4*k,cy-4*k),ImVec2(x+4*k,cy+4*k),IM_COL32(100,170,255,255),1.8f*k);
 dl->AddLine(ImVec2(x+4*k,cy-4*k),ImVec2(x-4*k,cy+4*k),IM_COL32(100,170,255,255),1.8f*k);
 label(stage==3&&sTagTourHud[3].load()?(es?"Ver":"Watch"):stage==2?(es?"Elegir":"Choose"):(es?"Continuar":"Continue"),x+11*k,IM_COL32(255,245,226,255),74*k);
 x=177*k;dl->AddTriangle(ImVec2(x,cy-5*k),ImVec2(x-5*k,cy+4*k),ImVec2(x+5*k,cy+4*k),IM_COL32(84,224,145,255),1.6f*k);
 label(es?"Volver":"Back",x+12*k,IM_COL32(255,245,226,255),65*k);
 if(stage==3&&sTagTourHud[3].load()){
  float xx=260*k;dl->AddRect(ImVec2(xx,cy-4*k),ImVec2(xx+8*k,cy+4*k),IM_COL32(240,132,200,255),0,0,1.5f*k);
  label(es?"Omitir CPU vs CPU":"Skip CPU vs CPU",xx+13*k,IM_COL32(255,245,226,255),145*k);
 }
 char title[128];if(stage==2&&sTagTourHud[0].load()>=0){int t=sTagTourHud[0].load();if(t>=4||(t>0&&Port_TagTourConfig(0)==0))snprintf(title,sizeof(title),es?"Contendientes CPU %d · Triángulo: el resto al azar":"CPU Contenders %d · Triangle: rest random",t+1);else snprintf(title,sizeof(title),es?"Equipo %d - P%d - Miembro %d":"Team %d - P%d - Member %d",t+1,sTagTourHud[2].load()+1,sTagTourHud[1].load()+1);}
 else if(stage==3)snprintf(title,sizeof(title),es?"Torneo - Ronda %d":"Tournament - Round %d",round+1);
 else snprintf(title,sizeof(title),"%s",stage==2?(es?"Torneo - Participantes":"Tournament - Entrants"):(es?"Torneo - Ajustes":"Tournament - Setup"));
 if(world&&stage==3&&screen.x>=590*k)
  snprintf(title,sizeof(title),es?"Mundial · Ronda %d":"World Tournament · Round %d",round+1);
 label(title,screen.x-185*k,IM_COL32(255,213,91,255),172*k);
}

// Invitation images share stock IDs with borrowed extra-stage previews. Read the
// original same-ISO resources by dedicated name; never trust a preview as BPE here.
extern "C" int Port_TournamentInvitationLoad(int invite,void *buffer){
 if(invite<0||invite>=5||buffer==NULL)return 0;
 char path[1400];snprintf(path,sizeof(path),"%s/tagteam-ui/tournament-invite-%d.bpe",Port_FileRoot(),invite);
 FILE *f=fopen(path,"rb");if(!f){fprintf(stderr,"bt3: tournament invitation missing: %s\n",path);return 0;}
 if(fseek(f,0,SEEK_END)!=0){fclose(f);return 0;}long size=ftell(f);rewind(f);
 uint32_t h[2];
 if(size<8||size>0xF000||fread(h,sizeof(h),1,f)!=1||h[0]!=264864||h[0]>0x41000||h[1]>(unsigned long)size-8){fclose(f);return 0;}
 rewind(f);memset(buffer,0,0xF000);bool ok=fread(buffer,1,(size_t)size,f)==(size_t)size;fclose(f);
 if(ok)fprintf(stderr,"bt3: tournament invitation %d loaded from dedicated original asset (%ld bytes)\n",invite,size);
 return ok?1:0;
}
