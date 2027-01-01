static std::atomic<int> sWorldSpeaker{0};
static std::atomic<Uint64> sWorldSpeakerSince{0};
extern "C" void Port_WorldSpeaker(int line) {
 if(sWorldSpeaker.exchange(line,std::memory_order_acq_rel)!=line)
  sWorldSpeakerSince.store(SDL_GetTicks(),std::memory_order_release);
}
extern "C" int Port_WorldSceneEnabled() {
 const char *assets=getenv("BT3_ESENCIA_TOUR_WORLD");
 return assets&&*assets&&Port_TagTourConfig(2)==0;
}
static SDL_GPUTexture *tournament_art(const char *dir, const char *name) {
 char path[1024];
 if(!dir||snprintf(path,sizeof(path),"%s/%s.rgba",dir,name)>=(int)sizeof(path))return nullptr;
 FILE *file=fopen(path,"rb");
 if(!file)return nullptr;
 uint32_t wh[2];
 if(fread(wh,4,2,file)!=2||!wh[0]||!wh[1]||wh[0]>4096||wh[1]>4096){fclose(file);return nullptr;}
 const size_t bytes=(size_t)wh[0]*wh[1]*4;
 auto *rgba=(uint8_t *)SDL_malloc(bytes);
 bool valid=rgba&&fread(rgba,1,bytes,file)==bytes&&fgetc(file)==EOF;
 fclose(file);
 if(!valid){SDL_free(rgba);return nullptr;}
 return Ui_Texture(rgba,wh[0],wh[1]);
}
static SDL_GPUTexture *world_art(const char *name) {
 return tournament_art(getenv("BT3_ESENCIA_TOUR_WORLD"),name);
}
static std::atomic<int> sWorldBracket{0}, sWorldBrowseStep{0}, sWorldIntroFrames{0};
static std::atomic<Uint64> sWorldFanfareAt{0};
extern "C" void Port_WorldFanfareStarted(void) {
 sWorldFanfareAt.store(SDL_GetTicks(),std::memory_order_release);
 if(getenv("BT3_SND_VERBOSE"))fprintf(stderr,"bt3: World Tournament fanfare starts seal cues\n");
}
static float world_fanfare_time() {
 const Uint64 now=SDL_GetTicks(),started=sWorldFanfareAt.load(std::memory_order_acquire);
 if(started&&now>=started&&now-started<13000)return (float)(now-started)/1000.f;
 return (float)sWorldIntroFrames.load(std::memory_order_relaxed)/60.f;
}

extern "C" void Port_WorldBracketContext(int ready,int browse,int step,int sequence) {
 if(!ready)sWorldIntroFrames.store(0,std::memory_order_relaxed);
 else if(TT_BracketIntro(sequence))sWorldIntroFrames.fetch_add(1,std::memory_order_relaxed);
 sWorldBracket.store(ready?(browse?2:1):0,std::memory_order_release);
 if(!ready)sWorldBrowseStep.store(0);
 else if(browse&&step)sWorldBrowseStep.fetch_add(step,std::memory_order_relaxed);
}

extern "C" int Port_WorldAncient(void);
static void ultimate_match_card(ImDrawList *,ImFont *,ImVec2,float,float,float,int,int,ImU32,bool=false);
static void ub_impact(ImDrawList *,ImFont *,ImVec2,float,float,const char *,bool,float,bool);

static bool world_result(int seq) {
 return (seq>=0xC9&&seq<=0xCC)||(seq>=0xFB&&seq<=0x100)||
        (seq>=0x12D&&seq<=0x131)||(seq>=0x15F&&seq<=0x161);
}
static bool world_rewards(int seq) {
 return (seq>=0x101&&seq<=0x106)||(seq>=0x162&&seq<=0x169);
}
static void tournament_dialogue(ImDrawList *d,ImVec2 s,const char *line,bool host,bool draft,float hostX,float hostY){
 const float k=s.y/720.f;
 auto *body=ImGui::GetFont();
 if(host){
  const float fs=17*k,wrap=SDL_min(s.x*.26f,235*k);
  const ImVec2 measured=body->CalcTextSizeA(fs,FLT_MAX,wrap,line);
  const float w=measured.x+23*k,h=measured.y+18*k;
  const float anchor=s.x*hostX,x=SDL_clamp(anchor-w*.5f,16*k,s.x-w-16*k),bottom=s.y*hostY;
  const ImU32 panel=IM_COL32(20,25,38,238);
  d->AddRectFilled(ImVec2(x,bottom-h),ImVec2(x+w,bottom),panel,6*k);
  d->AddTriangleFilled(ImVec2(anchor-5*k,bottom),ImVec2(anchor+5*k,bottom),ImVec2(anchor,bottom+8*k),panel);
  d->AddText(body,fs,ImVec2(x+11*k,bottom-h+8*k),IM_COL32(251,248,238,255),line,nullptr,wrap);
  return;
 }
 auto *bold=Ui_FontBold();if(!bold)bold=body;
 const float fs=18*k,wrap=SDL_min(s.x*(draft?.27f:.45f),400*k);
 const ImVec2 measured=bold->CalcTextSizeA(fs,FLT_MAX,wrap,line);
 const float w=measured.x+64*k,h=measured.y+42*k;
 const bool motion=Port_Setting("mod_title_motion",1)!=0;
 const float pulse=motion?1.f+.035f*(float)SDL_sin(ImGui::GetTime()*8.):1.f;
 const ImVec2 c(draft?s.x*.76f:s.x*.31f,draft?s.y*.23f:s.y*.835f);
 ImVec2 vertices[44];
 for(int i=0;i<44;i++){
  const float theta=(float)i*(6.2831853f/44.f);
  const float spike=(i%2?.88f:1.11f)*pulse;
  const float cx=SDL_cosf(theta),sy=SDL_sinf(theta);
  vertices[i]=ImVec2(c.x+SDL_copysignf(SDL_powf(SDL_fabsf(cx),.58f),cx)*w*.5f*spike,
                    c.y+SDL_copysignf(SDL_powf(SDL_fabsf(sy),.68f),sy)*h*.5f*spike);
 }
 d->AddConcavePolyFilled(vertices,44,IM_COL32(255,244,210,250));
 d->AddPolyline(vertices,44,IM_COL32(78,39,42,255),2.5f*k,ImDrawFlags_Closed);
 d->AddText(bold,fs,ImVec2(c.x-measured.x*.5f,c.y-measured.y*.5f),IM_COL32(48,25,34,255),line,nullptr,wrap);
}

static void world_caption(ImDrawList *d,ImVec2 s,int speaker,bool draft=false) {
 const bool es=Port_Setting("mod_language",1)==1;
 const float k=s.y/720.f;
 static const char *announcements[][2]={
  {"Por aquí, aspirantes.","Contestants, this way please."},
  {"La inscripción está por cerrar.","Registration is about to close."},
  {"¡Comienza el Torneo Mundial de Artes Marciales!","The World Martial Arts Tournament begins!"},
  {"¡Este combate decidirá al campeón mundial!","This match will decide the world champion!"},
  {"¡El combate tendrá dos asaltos!","This bout will have two rounds!"},
  {"Queda un aspirante. ¿Quién se llevará la victoria?","One challenger remains. Who will win?"},
  {"¡Ha aparecido un retador inesperado!","An unexpected challenger has stepped forward!"},
  {"¡Este combate tendrá tres asaltos!","This bout will have three rounds!"},
  {"¡Se siente la tensión entre los dos contendientes!","You can feel the tension between these contenders!"},
  {"¡El público está impresionado por su habilidad y rapidez!","The crowd is amazed by their skill and speed!"},
  {"¡Llegamos a semifinales!","We've reached the semifinals!"},
  {"Dos grandes competidores. ¿Quién ganará?","Two strong competitors. Who will win?"},
  {"¿Quién saldrá vencedor del combate final?","Who will prevail in the final match?"},
  {"¡Atención, comienza el combate final!","Everyone, the final match is here!"},
  {"¿Quién se llevará el título mundial?","Who will take the world title?"},
  {"¿Quién es el verdadero campeón?","Who is the true champion?"},
  {"Bien, entonces.","All right, then."},
  {"¡Comienza la primera ronda!","The first round begins!"},
  {"¡Muy bien!","All right!"},
  {"¡Comienza la segunda ronda!","The second round begins!"},
  {"¡Continuemos!","Let's continue!"},
  {"¡Comienza la tercera ronda!","The third round begins!"},
  {"¡Sigamos!","Moving on!"},
  {"¡Comienzan las semifinales!","The semifinals begin!"},
  {"Gracias por esperar.","Thank you for waiting."},
  {"Y ahora…","And now…"},
  {"¡Comienza la final!","The final match begins!"},
  {"¿Quién saldrá vencedor?","Who will come out on top?"},
  {"¿Están listos?","Are you ready?"},
  {"Acérquense, por favor.","Please step forward."},
  {"¡Qué enfrentamiento tan interesante!","What an interesting matchup!"},
  {"¡Este es el combate que nadie querrá perderse!","This is the match to watch!"},
  {"¡Los dos contendientes están llenos de energía!","Both contestants are full of energy!"},
  {"¡A los dos se les ve con ganas de pelear!","Both contestants look ready to fight!"},
  {"¡Ya saltan chispas!","The sparks are already flying!"},
  {"¡Esto es un duelo de fuerza!","This is a contest of strength!"},
  {"¡De pronto el combate se puso interesante!","This match just got interesting!"},
  {"Ninguno puede disimular los nervios.","Neither can hide their nerves."},
  {"¡Un combate que deja sin aliento!","What a breathtaking battle!"},
  {"¡Este combate pasará a la historia!","This will be a fight to remember!"},
  {"Esto se puede complicar.","This could get rough."},
  {"¡Hasta yo me estoy emocionando!","Even I'm getting excited!"},
  {"¡Felicidades!","Congratulations!"},
 };
 const int announcement=speaker-1-0x22;
 const char *line=announcement>=0&&announcement<SDL_arraysize(announcements)?announcements[announcement][es?0:1]:nullptr;
 if(speaker==-1)line=es?"Aún te falta mucho entrenamiento.":"You still have a lot of training to do.";
 if(speaker==-2)line=es?"¡Adelante, ataca!":"Go on, attack!";
 if(speaker==-3)line=es?"¡Babidi! ¡No dejaré que te salgas con la tuya!":"Babidi! I won't let you have your way!";
 if(!line)return;
 tournament_dialogue(d,s,line,speaker<0,draft,.817f,.194f);
}

static SDL_GPUTexture *world_venue_art(bool ancient) {
 if(ancient){
  static auto *arena=world_art("arena-ancient");
  return arena;
 }
 static auto *arena=world_art("arena-modern");
 return arena;
}

static void world_selection_caption() {
 const Uint64 since=sWorldSpeakerSince.load(std::memory_order_acquire);
 if(sWorldSpeaker.load(std::memory_order_acquire)==0x23 && SDL_GetTicks()-since<3600)
  world_caption(ImGui::GetForegroundDrawList(),ImGui::GetIO().DisplaySize,0x23,true);
}

static void world_sun_rays(ImDrawList *d,ImVec2 c,float radius,float alpha) {
 static auto *rays=world_art("rayos-sol");
 if(!rays||alpha<=0.f)return;
 const auto t=ImTextureRef((ImTextureID)(intptr_t)rays);
 d->AddImage(t,ImVec2(c.x-radius,c.y-radius),ImVec2(c.x+radius,c.y+radius),
             ImVec2(0,0),ImVec2(1,1),IM_COL32(255,255,255,(int)(255*SDL_clamp(alpha,0.f,1.f))));
}
static bool world_opening_strokes(ImDrawList *d,ImVec2 s,float k,int sequence,bool motion) {
 if(!motion||sequence>=0x38)return false;
 static auto *glyph=world_art("sello-trazos");
 static auto *brushAtlas=world_art("sello-pincel");
 const float elapsed=world_fanfare_time();
 if(elapsed>=8.9f)return false;
 const float sweep=SDL_clamp((elapsed-4.16f)/4.0f,0.f,1.f);
 const float eased=sweep*sweep*(3.f-2.f*sweep);
 const ImVec2 c(s.x*.5f,s.y*.49f);
 const float glyphSize=s.y*(.92f-.65f*eased);
 d->AddRectFilled(ImVec2(0,0),s,IM_COL32(25,12,22,255));
 if(elapsed>=4.16f){
  const float radius=s.y*(1.05f-.881f*eased);
  d->AddCircle(c,radius,IM_COL32(117,25,35,255),96,13*k);
  d->AddCircle(c,radius-3*k,IM_COL32(241,59,42,255),96,6*k);
 }
 if(elapsed>7.78f){
  const float q=SDL_clamp((elapsed-7.78f)/.54f,0.f,1.f);
  const float f=SDL_clamp((elapsed-8.27f)/.74f,0.f,1.f);
  world_sun_rays(d,c,s.y*(.59f+.18f*q),q*(1-f));
 }
 if(glyph){
  const ImVec2 tl(c.x-glyphSize*.5f,c.y-glyphSize*.5f),br(c.x+glyphSize*.5f,c.y+glyphSize*.5f);
  if(elapsed>=3.22f){
   d->AddImage(ImTextureRef((ImTextureID)(intptr_t)glyph),tl,br);
  }else if(auto *brush=brushAtlas){
   const int frame=SDL_clamp((int)(elapsed*30.f),0,95);
   const float x=(float)((frame%12)*256+2),y=(float)((frame/12)*256+2);
   d->AddImage(ImTextureRef((ImTextureID)(intptr_t)brush),tl,br,
      ImVec2(x/3072.f,y/2048.f),ImVec2((x+252.f)/3072.f,(y+252.f)/2048.f));
  }
 }
 return true;
}

static void world_finale(ImDrawList *d,ImVec2 size,ImFont *font,float k,float elapsed,
                         bool es,bool champion,bool finalist,bool motion) {
 const float p=motion?SDL_clamp(elapsed*1.42f,0.f,1.f):1.f;
 const float ease=1.f-(1.f-p)*(1.f-p)*(1.f-p);
 const float flare=motion?SDL_max(0.f,1.f-elapsed*1.85f):0.f;
 const float cy=size.y*.445f+(champion?110.f:-30.f)*k*(1.f-ease);
 const ImVec2 center(size.x*.5f,cy);
 const ImU32 inset=champion?IM_COL32(46,24,16,246):IM_COL32(41,8,22,249);
 const ImU32 edge=champion?IM_COL32(250,177,62,250):IM_COL32(219,53,77,238);
 const ImU32 shadow=champion?IM_COL32(79,34,12,255):IM_COL32(89,12,36,255);
 const ImU32 ink=champion?IM_COL32(255,238,174,255):IM_COL32(255,222,229,255);
 d->AddRectFilled(ImVec2(0,0),size,IM_COL32(11,7,18,(int)((champion?166:217)*ease)));
 if(champion){
  world_sun_rays(d,center,size.y*(.61f+.16f*ease),.48f+.43f*flare);
  for(int i=0;i<42;i++){
   const float seed=(float)((i*73+21)%101)/101.f;
   const float q=motion?SDL_fmodf(elapsed*(.19f+.22f*seed)+i*.113f,1.f):seed;
   const float x=size.x*(.09f+.83f*(float)((i*29+27)%109)/109.f);
   const float y=size.y*(.95f-.92f*q);
   const float a=SDL_sinf(q*3.141593f)*ease;
   const float r=(2.f+3.8f*seed)*k;
   d->AddQuadFilled(ImVec2(x-r,y),ImVec2(x,y-r*1.7f),ImVec2(x+r,y),ImVec2(x,y+r*1.7f),
                    IM_COL32(255,184+(i%3)*18,75+(i%4)*22,(int)(215.f*a)));
  }
 }else{
  for(int i=0;i<13;i++){
   const float x=size.x*(float)((i*47+3)%101)/100.f;
   const float y=size.y*(.08f+.88f*(float)((i*31+7)%101)/100.f);
   const float reach=(40.f+30.f*(i%4))*k;
   d->AddLine(ImVec2(x-reach,y+21*k),ImVec2(x+reach,y-21*k),
              IM_COL32(184,30,68,(int)((43.f+150.f*flare)*ease)),(1.f+2.f*flare)*k);
  }
  if(flare>0.f)d->AddRectFilled(ImVec2(0,0),size,IM_COL32(190,19,51,(int)(74.f*flare)));
 }
 const float slant=(champion?21.f:32.f)*k;
 const float width=size.x*(.32f+.25f*ease);
 const float half=(champion?98.f:87.f)*k;
 const ImVec2 a(center.x-width,cy-half+slant),b(center.x+width,cy-half-slant);
 const ImVec2 c(center.x+width,cy+half-slant),e(center.x-width,cy+half+slant);
 d->AddQuadFilled(a,b,c,e,inset);
 d->AddLine(a,b,edge,2.8f*k);
 d->AddLine(e,c,edge,3.2f*k);
 const char *title=champion?(es?"¡CAMPEÓN!":"CHAMPION!"):
       finalist?(es?"SUBCAMPEÓN":"RUNNER-UP"):(es?"ELIMINADO":"ELIMINATED");
 float fs=(champion?135.f:119.f)*k*(1.f+(champion?-.18f:.33f)*(1.f-ease));
 float tw=font->CalcTextSizeA(fs,FLT_MAX,0,title).x;
 if(tw>size.x*.89f){fs*=size.x*.89f/tw;tw=size.x*.89f;}
 const ImVec2 at(center.x-tw*.5f,cy-fs*.58f);
 const float offset=(champion?8.f:10.f)*k;
 d->AddText(font,fs,ImVec2(at.x+3*k,at.y+offset),shadow,title);
 d->AddText(font,fs,at,ink,title);

}

static SDL_GPUTexture *world_crowd(bool ancient) {
 if(ancient){static auto *image=world_art("grada-ancient");return image;}
 static auto *image=world_art("grada-modern");
 return image;
}

static SDL_GPUTexture *world_host(bool ancient,bool speaking) {
 if(ancient){
  auto *idle=guide_use(GUIDE_JACKIE).get(0,[]{return world_art("jackie-idle");});
  auto *comment=guide_use(GUIDE_JACKIE).get(1,[]{return world_art("jackie-talk");});
  return speaking?comment:idle;
 }
 auto *idle=guide_use(GUIDE_SHIN).get(0,[]{return world_art("kai-idle");});
 auto *comment=guide_use(GUIDE_SHIN).get(1,[]{return world_art("kai-talk");});
 return speaking?comment:idle;
}

static void tournament_match_focus(const TTBracketView &v, int gate, ImDrawList *d, ImVec2 s, ImFont *font,
                                   bool motion,bool es) {
 if(v.match<0||v.match>=16)return;
 const float k=s.y/720.f,time=(float)ImGui::GetTime(),left=27*k;
 constexpr ImU32 gold=IM_COL32(248,205,143,255),cream=IM_COL32(255,244,225,255);
 auto label=[&](const char *text,float x,float y,float h,ImU32 color){
  d->AddText(font,h*k,ImVec2(x+k,y+k),IM_COL32(15,9,21,230),text);
  d->AddText(font,h*k,ImVec2(x,y),color,text);
 };
 static int match=-1, selected=-1, priorRound=-1, phase=-1;
 static float entered=0, changed=0;
 const bool versus=(v.flags&0x40)||(v.sequence>=1&&v.sequence<=0xB);
 const int matchWinner=TT_BracketWinner(&v,v.match);
 const bool outcome=(v.flags&0x20)||(v.sequence>=0x97&&v.sequence<=0x99)||matchWinner>=0;
 const int mode=versus?1:outcome?2:0;
 const int step=sWorldBrowseStep.exchange(0,std::memory_order_relaxed);
 if(v.match!=match||gate!=2){match=v.match;selected=match;}
 const int previous=selected;
 if(gate==2&&step){
  selected=SDL_clamp(selected+step,0,15);
  if(getenv("BT3_SND_VERBOSE"))fprintf(stderr,"bt3: World bracket focus %d (current %d)\n",selected+1,match+1);
 }
 if(mode!=phase||selected!=previous||priorRound!=v.round){entered=time;phase=mode;}
 if(priorRound!=v.round){priorRound=v.round;changed=time;}
 const float elapsed=time-entered;
 const float p=motion?SDL_clamp(elapsed*3.f,0.f,1.f):1.f;
 const float eased=1.f-(1.f-p)*(1.f-p)*(1.f-p);
 const float panelW=SDL_min(s.x*(versus?.66f:.59f),(versus?758.f:670.f)*k);
 const float panelH=(versus?318.f:234.f)*k;
 const float y=145*k+(motion?SDL_max(0.f,1.f-(time-changed)*2.6f)*12*k:0.f);
 char title[80];
 const bool current=selected==match;
 if(current&&outcome)snprintf(title,sizeof(title),"%s",es?"Resultado del combate":"Match result");
 else if(versus)snprintf(title,sizeof(title),"%s",es?"Cara a cara":"Face-off");
 else if(current)snprintf(title,sizeof(title),es?"Próximo combate · Ronda %d":"Next match · Round %d",v.round+1);
 else snprintf(title,sizeof(title),es?"Combate %d de 16":"Match %d of 16",selected+1);
 d->AddRectFilled(ImVec2(left,y),ImVec2(left+panelW,y+panelH),IM_COL32(22,15,29,219),8*k);
 d->AddRect(ImVec2(left,y),ImVec2(left+panelW,y+panelH),IM_COL32(189,142,102,180),8*k);
 label(title,left+16*k,y+11*k,19,gold);
 const int winner=outcome&&current?matchWinner:-1;
 const float mid=left+panelW*.5f,sideW=(panelW-72*k)*.5f;
 d->PushClipRect(ImVec2(left,y+37*k),ImVec2(left+panelW,y+panelH-9*k),true);
 for(int side=0;side<2;side++){
  const int team=v.entrant[selected][side];
  const float origin=side?mid+20*k:left+16*k;
  if(team<0||team>=17||v.count[team]<=0){
   label(es?"Por definir":"TBD",origin,y+108*k,15,cream);
   continue;
  }
  const int count=SDL_clamp(v.count[team],1,5);
  const int cols=SDL_min(3,count), rows=(count+cols-1)/cols;
  const float gap=5*k, h=(versus?(rows==1?209.f:122.f):(rows==1?142.f:84.f))*k;
  const float w=(sideW-gap*(cols-1))/cols;
  const ImU32 edge=winner==team?gold:side?IM_COL32(225,145,101,240):IM_COL32(115,194,222,240);
  const float shift=(side?1.f:-1.f)*(1.f-eased)*(versus?150.f:20.f)*k;
  const float winnerLift=winner==team&&motion?SDL_sin(eased*1.57f)*26*k:0.f;
  const float top=(outcome?69.f:46.f)*k;
  for(int i=0;i<count;i++){
   ultimate_match_card(d,font,ImVec2(origin+(w+gap)*(i%cols)+shift,y+top+(h+4*k)*(i/cols)-winnerLift),
                       w,h,k*(rows==1?.78f:.55f),v.character[team][i],v.costume[team][i],edge,true);
  }
  if(winner>=0&&team!=winner)d->AddRectFilled(ImVec2(origin,y+43*k),ImVec2(origin+sideW,y+221*k),IM_COL32(15,11,20,125),4*k);
 }
 if(versus){
  const ImVec2 hit(mid,y+149*k);
  const float t0=motion?SDL_clamp((elapsed-.12f)*3.8f,0.f,1.f):1.f;
  for(int i=0;i<19;i++){
   const float theta=i*(6.2831853f/19.f);
   const float dx=SDL_cosf(theta),dy=SDL_sinf(theta);
   const float r=(13.f+t0*(18.f+i%4*6.f))*k;
   const float strength=motion?1.f-t0:0.f;
   d->AddLine(ImVec2(hit.x+dx*r,hit.y+dy*r),ImVec2(hit.x+dx*(r+18*k),hit.y+dy*(r+18*k)),
              IM_COL32(255,211,113,(int)(220*strength)),(1.0f+2.f*strength)*k);
  }
  const float fs=(34.f+(1.f-t0)*13.f)*k;
  const float tw=font->CalcTextSizeA(fs,FLT_MAX,0,"VS").x;
  d->AddText(font,fs,ImVec2(hit.x-tw*.5f+2*k,hit.y-fs*.5f+2*k),IM_COL32(34,17,32,255),"VS");
  d->AddText(font,fs,ImVec2(hit.x-tw*.5f,hit.y-fs*.5f),IM_COL32(255,228,148,255),"VS");
 }
 else label("VS",mid-10*k,y+105*k,16,gold);
 d->PopClipRect();
 if(gate==2)label(es?"Stick derecho  ‹  Combates  ›":"Right stick  ‹  Matches  ›",left+14*k,y+207*k,13,cream);
}

static void world_scene(const TTBracketView &v) {
 const int gate=sWorldBracket.load(std::memory_order_acquire);
 if(world_rewards(v.sequence))return;
 const auto s=ImGui::GetIO().DisplaySize;
 const float k=s.y/720.f;
 const float time=(float)ImGui::GetTime();
 const bool es=Port_Setting("mod_language",1)==1;
 const bool motion=Port_Setting("mod_title_motion",1)!=0;
 const int speaker=sWorldSpeaker.load(std::memory_order_acquire);
 auto *d=ImGui::GetForegroundDrawList();
 const bool intro=TT_BracketIntro(v.sequence);
 if(!gate){
  d->AddRectFilled(ImVec2(0,0),s,IM_COL32(16,14,25,255));
  return;
 }
 if(intro&&world_opening_strokes(d,s,k,v.sequence,motion))return;
 const bool ancient=Port_WorldAncient()!=0;
 static auto *clouds=world_art("nubes");
 static auto *skyOld=world_art("cielo-frente-ancient");
 static auto *skyNew=world_art("cielo-frente-modern");
 static auto *jackieShadow=world_art("sombra-jackie");
 static auto *kaiShadow=world_art("sombra-kai");
 static auto *grassOld=world_art("cesped-frente-ancient");
 static auto *grassNew=world_art("cesped-frente-modern");
 static auto *seal=world_art("mundial-sello");
 d->AddRectFilled(ImVec2(0,0),s,IM_COL32(31,23,36,255));
 const float drift=motion?(float)SDL_sin(time*.24)*4*k:0;
 const float bleed=8*k, imageW=s.x+bleed*2, imageH=s.y+bleed*2;
 const ImVec2 origin(-bleed+drift,-bleed);
 auto point=[&](float u,float t){return ImVec2(origin.x+u*imageW,origin.y+t*imageH);};
 if(auto *patio=world_venue_art(ancient))
  d->AddImage(ImTextureRef((ImTextureID)(intptr_t)patio),origin,point(1,1));
 if(clouds){
  d->PushClipRect(ImVec2(0,0),ImVec2(s.x,s.y*.31f),true);
  const auto tex=ImTextureRef((ImTextureID)(intptr_t)clouds);
  for(int i=0;i<3;i++){
   const float rate=.009f+.002f*i;
   const float t=motion?SDL_fmodf(time*rate+.39f*i,1.46f)-.44f:.05f+.35f*i;
   const float y=.018f+(float)(i%2)*.041f;
   d->AddImage(tex,point(t,y),point(t+.32f,y+.118f),ImVec2(0,0),ImVec2(1,1),IM_COL32(255,255,255,174+i*20));
  }
  d->PopClipRect();
  if(auto *front=ancient?skyOld:skyNew)
   d->AddImage(ImTextureRef((ImTextureID)(intptr_t)front),origin,point(1.f,390.f/941.f));
 }
 if(auto *crowd=world_crowd(ancient)){
  const int frame=motion?(int)(time*12.f)%30:0;
  const float u=(frame%6)/6.f,v0=(frame/6)*.2f;
  const auto tex=ImTextureRef((ImTextureID)(intptr_t)crowd);
  d->AddImage(tex,point((ancient?872.f:920.f)/1672.f,(ancient?291.f:252.f)/941.f),
              point(1.f,(ancient?458.f:468.f)/941.f),ImVec2(u,v0),ImVec2(u+1.f/6.f,v0+.2f));
 }
 d->AddRectFilledMultiColor(ImVec2(0,0),s,IM_COL32(18,22,37,118),IM_COL32(18,22,37,10),
                            IM_COL32(27,16,31,4),IM_COL32(27,16,31,62));
 const int hostId=ancient?GV_JACKIE:GV_KAI;
 const auto pose=hostPose(hostId,speaker<0,motion,120);
 if(auto *actor=world_host(ancient,pose.gesture)){
  const float h=SDL_min((ancient?529.f:508.f)*k,s.x*.472f),width=h*(256.f/376.f);
  const ImVec2 foot=point(.817f,.945f);
  const float density=h/376.f;
  if(auto *shadow=ancient?jackieShadow:kaiShadow)
   d->AddImage(ImTextureRef((ImTextureID)(intptr_t)shadow),ImVec2(foot.x-126*density,foot.y-37*density),
              ImVec2(foot.x+304*density,foot.y+91*density));
  const int frame=pose.frame;
  const float u=(frame%15)/15.f,t=(frame/15)*.125f;
  ImVec2 lo(foot.x-width*.5f,foot.y-h+4*density),hi(foot.x+width*.5f,foot.y+4*density);
  d->AddImage(ImTextureRef((ImTextureID)(intptr_t)actor),lo,hi,ImVec2(u,t),ImVec2(u+1.f/15,t+.125f));
  guideLips(hostId,d,lo,hi,frame,motion && speaker<0,pose.gesture,ancient?(pose.gesture?lipjackie1:lipjackie0):(pose.gesture?lipkai1:lipkai0));
  if(auto *grass=ancient?grassOld:grassNew)
   d->AddImage(ImTextureRef((ImTextureID)(intptr_t)grass),point(.712f,.926f),point(.922f,.964f));
 }

 auto *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 auto label=[&](const char *text,float x,float y,float h,ImU32 color){
  d->AddText(font,h*k,ImVec2(x+1*k,y+1*k),IM_COL32(15,9,21,230),text);
  d->AddText(font,h*k,ImVec2(x,y),color,text);
 };
 constexpr ImU32 gold=IM_COL32(248,205,143,255),cream=IM_COL32(255,244,225,255);
 const float left=27*k;
 label(es?"Torneo Mundial":"World Tournament",left,27*k,30,gold);
 static Uint64 lastReveal=0;
 static float revealAt=0;
 if(intro){
  const Uint64 mark=sWorldFanfareAt.load(std::memory_order_acquire);
  if(mark!=lastReveal||!revealAt){lastReveal=mark;revealAt=time;}
  const float q=motion?SDL_clamp((time-revealAt)*1.52f,0.f,1.f):1.f;
  const float ease=q*q*(3.f-2.f*q);
  const ImVec2 c((.50f-.21f*ease)*s.x,(.49f-.11f*ease)*s.y);
  if(ease<1.f){
   d->AddRectFilled(ImVec2(0,0),s,IM_COL32(25,12,22,(int)(230.f*(1.f-ease))));
   world_sun_rays(d,c,s.y*(.63f+.16f*ease),1.f-ease);
  }
  const float diameter=(150.f+76.f*(1-ease))*k;
  if(seal)d->AddImage(ImTextureRef((ImTextureID)(intptr_t)seal),
       ImVec2(c.x-diameter*.5f,c.y-diameter*.5f),ImVec2(c.x+diameter*.5f,c.y+diameter*.5f));
  if(q>.65f){
   const char *title=es?"Apertura del Mundial":"Tournament opening";
   const float fs=32*k,w=font->CalcTextSizeA(fs,FLT_MAX,0,title).x;
   label(title,s.x*.29f-w*.5f,378*k,32,gold);
  }
  world_caption(d,s,speaker);
  return;
 }
 revealAt=0;
 static int resultKind=0;
 static float resultAt=0.f;
 if(world_result(v.sequence)){
  const bool finalist=v.sequence>=0x15F&&v.sequence<=0x161;
  bool won=v.sequence>=0xFB&&v.sequence<=0x131;
#ifdef BT3_WORLD_VISUAL_FIXTURE
  if(const char *fixture=getenv("BT3_TEST_WORLD_RESULT"))won=strcmp(fixture,"champion")==0;
#endif
  const int kind=won?2:finalist?3:1;
  if(resultKind!=kind){resultAt=time;resultKind=kind;}
  world_finale(d,s,font,k,time-resultAt,es,won,finalist,motion);
  world_caption(d,s,speaker);
  return;
 }
 resultKind=0;
 if(v.match<0||v.match>=16){world_caption(d,s,speaker);return;}

 tournament_match_focus(v,gate,d,s,font,motion,es);
 world_caption(d,s,speaker);
}

