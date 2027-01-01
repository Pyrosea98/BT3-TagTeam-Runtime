// Native Select menu: game owns navigation; render thread receives one packed snapshot.
#include "grand_individual.h"
#include "mod_menu_model.h"
#include "../../include/tag_tournament_port.h"
#include "../../include/mod_story.h"
static std::atomic<int> sTourSetupView[11];
static std::atomic<int> sScenarioVariant{0};
static std::atomic<unsigned> sStoryView{0}; // outcome | progress<<4 | zeni<<8, packed by the game thread
static std::atomic<int> sStoryBalance[2],sStoryDifficulty{1};
static std::atomic<int> sStoryClearRank{0},sStoryDensity{0},sStoryCheckpoint{0};
static std::atomic<int> sStoryChapter{0};         // chapter shown: the selected one, or the one a result is for
static std::atomic<unsigned> sStoryUnlocked{1u};  // bit n: chapter n can be played (n-1 cleared)
static std::atomic<int> sStoryGrantedBall{-1},sStoryNewChapter{-1},sStoryNewSaga{-1};
static std::atomic<bool> sStoryFarewellDone{false};
static std::atomic<unsigned> sStorySagaState[ST_SAGA_COUNT],sStoryWelcomeRequest[ST_SAGA_COUNT],sStoryWelcomeAck[ST_SAGA_COUNT];
/* story_test_unlock_all=1 (default 0): a tester's setting that opens every authored chapter of an open saga without
   touching the save (chapter testing on a fresh profile). */
static int mod_story_unlocked(int chapter){int i;if(chapter<0||chapter>=ST_COUNT||!(Port_StorySagaState(stChapters[chapter].saga)&2))return 0;if(Port_Setting("story_test_unlock_all",0)==1||Port_StoryProgress(chapter))return 1;for(i=0;i<ST_COUNT;i++)if(stChapters[i].sequence<stChapters[chapter].sequence&&stChapters[i].saga==stChapters[chapter].saga&&!Port_StoryProgress(i)&&!Port_StoryLegacyClear(i))return 0;return 1;}
/* Persistent profile preference, game-thread only. Render thread acknowledges
   a greeting after starting it; no file I/O or settings writes in the renderer. */
static void mod_story_sagas_publish(){
 for(int saga=0;saga<ST_SAGA_COUNT;saga++){
  unsigned state=Port_StorySagaState(saga),count=0;char key[48];
  sStorySagaState[saga].store(state);
  for(int i=0;i<ST_COUNT;i++)if(stChapters[i].saga==saga&&mod_story_unlocked(i))count++;
  snprintf(key,sizeof(key),"story_guide_seen_saga%d",saga);
  if((state&3)==3&&count){
   if(sStoryWelcomeAck[saga].exchange(0)==count){Port_SettingSave(key,(int)count);Port_SettingsWrite();}
   sStoryWelcomeRequest[saga].store(Port_Setting(key,0)==(int)count?0:count);
  }else sStoryWelcomeRequest[saga].store(0);
 }
}
static void mod_story_publish(int selected=-1){mod_story_sagas_publish();sStoryDensity.store(Port_Setting("story_density_full",0)==1);sStoryCheckpoint.store(Port_StoryHasCheckpoint());int chapter=0,zeni=0,outcome=Port_StoryLastOutcome(&chapter,&zeni);unsigned open=0;
 if(selected>=0&&selected<ST_COUNT&&outcome==ST_NONE)chapter=selected;if(chapter<0||chapter>=ST_COUNT)chapter=0;
 for(int n=0;n<ST_COUNT&&n<32;n++)if(mod_story_unlocked(n))open|=1u<<n;sStoryUnlocked.store(open);sStoryChapter.store(chapter);
 sStoryBalance[0].store(Port_StoryBalanceBefore());sStoryBalance[1].store(Port_StoryBalanceAfter());
 sStoryClearRank.store(Port_StoryClearRank(chapter));
 sStoryGrantedBall.store(Port_StoryGrantedBall());sStoryNewChapter.store(Port_StoryUnlockedChapter());sStoryNewSaga.store(Port_StoryUnlockedSaga());
 sStoryView.store((unsigned)outcome|(Port_StoryProgress(chapter)<<4)|((unsigned)(zeni<0?0:zeni)<<8),std::memory_order_release);}
static std::atomic<int> sCoopSetupView[5],sModeSetupView[MO_N+1]; /* round 209: the answers, and the mode */
static const char *sg_name(int,bool);
static ModMenuState sModMenuGame={0,0,0}; // touched only by MainMenu's game thread
static std::atomic<unsigned> sModMenuView{0};
static std::atomic<unsigned> sMainBallMask{0};
static std::atomic<int> sHomeClick{-1};
extern "C" void Port_ModMenuSetBalls(unsigned mask){sMainBallMask.store(mask&127,std::memory_order_release);}
static int sModLastPlay=-1,sModResumePlay=-1;static int sModMenuLaunching; // game thread only
static int sModStoryChain=-1; // the story interlude the menu launches by itself next (-1 none)
static std::atomic<int> sModMenuSettings{-1};
extern "C" void Port_ModMenuNativeStay(void){sModMenuLaunching=0;}
extern "C" int Port_ModMenuAtmosphere(void){
 unsigned view=sModMenuView.load(std::memory_order_acquire);
 int page=view&255,chapter=(view>>8)&255;
 if(page==MM_STORY&&chapter<ST_COUNT){
  int saga=stChapters[chapter].saga;
  if(saga==0||saga==1)return 3;
 }
 return page==MM_STORY||page==MM_STORY_RESULT||page==MM_STORY_SAGAS?1:
        page==MM_SCENARIOS||page==MM_CHALLENGES?2:0;
}
static std::atomic<int> sBardockLine{-1};
extern "C" int Port_BardockMenuRoll(int choices){static Uint64 state=SDL_GetPerformanceCounter();return SDL_rand_r(&state,choices);}
extern "C" int Port_BardockAtHome(){
 return (sModMenuView.load(std::memory_order_acquire)&255)==MM_ROOT &&
        !sModMenuLaunching && getenv("BT3_ESENCIA_INTERFACE");
}
extern "C" void Port_BardockCaption(int line){
 sBardockLine.store(line,std::memory_order_release);
 if(getenv("BT3_SND_VERBOSE"))fprintf(stderr,"bardock menu caption %d\n",line);
}
static const char *bardock_caption(int line,bool es){
 switch(line){
 case 1:return es?"¡Nadie se interpondrá en mi camino!":"Nobody's getting in my way!";
 case 4:return es?"¡Yo cambiaré el futuro!":"I'll change the future!";
 case 40:return es?"¡Yo me encargo!":"I'll handle this!";
 case 42:return es?"¡No puedo morir hasta vengar a mis compañeros!":"I can't die until I've avenged my comrades!";
 default:return nullptr;
 }
}
extern "C" int Port_ModMenuActive(void){return (sModMenuView.load(std::memory_order_acquire)&255)!=0;}
static void mod_bt2_page_open(){int part=SDL_clamp(Port_Setting("bt2_part",0),0,206);if(mm_bt2_saga(part)==23)part=mmBt2First[24];
 sModMenuGame.cursor=part;sModMenuGame.pick=SDL_clamp(Port_Setting("bt2_level",0),0,2);}
extern "C" void Port_ModMenuReset(void){sModMenuLaunching=0;sModMenuGame={0,0,0};sModMenuView.store(0,std::memory_order_release);sModMenuSettings.store(-1);sAchievementPick.store(-1);sAchievementBack.store(false);}
extern "C" void Port_TowerPick(int);
extern "C" int Port_ModMenuStep(unsigned pressed,unsigned repeat,int *players,int *sound){
 if(sModMenuLaunching)return -1;
 if(sBt2Start.exchange(false)){*sound=1;sModResumePlay=20;sModMenuLaunching=1;return 240;} /* round 184: BT2's story, from the settings window */
 int click=sHomeClick.exchange(-1,std::memory_order_acq_rel);if(sModMenuGame.page==MM_ROOT&&sMainBallMask.load(std::memory_order_acquire)==127&&((pressed&0x80000)||click==0x1ff)){*sound=1;sModMenuLaunching=1;return 202;}if(click>=0&&(click>>8)==MM_MODESETUP&&sModMenuGame.page==MM_MODESETUP){if((click&255)<MO_Rows(&sModMenuGame.mode)){sModMenuGame.mode.cursor=click&255;if(MO_Row(&sModMenuGame.mode,click&255)==MO_START)pressed|=0x200;else{repeat=(repeat&~15u)|2;}}}
 else if(click>=0&&(click>>8)==sModMenuGame.page&&(click&255)<mm_count(sModMenuGame.page)){sModMenuGame.cursor=click&255;pressed|=0x200;}
 if(sModMenuGame.page==MM_STORY_RESULT&&sStoryNewSaga.load()==1&&!sStoryFarewellDone.load()){*sound=-1;return -1;}
 if(sModStoryChain>=0){int next=sModStoryChain;sModStoryChain=-1; /* a scene-only interlude follows: no menu in between */
  Port_ScenarioClear();Port_StoryChoose(next);Port_CoopReset();sModLastPlay=7;sModMenuLaunching=1;return 1;}
 if(sModMenuGame.page==MM_ACHIEVEMENTS){
  int picked=sAchievementPick.exchange(-1,std::memory_order_acq_rel);
  if(picked>=0&&picked<MA_COUNT)sModMenuGame.cursor=picked;
  if(sAchievementBack.exchange(false,std::memory_order_acq_rel))pressed|=0x100;
 }
 int from=sModMenuGame.page==MM_SPECTATE?9:sModMenuGame.page==MM_PLAY?mm_play_id(sModMenuGame.cursor):(sModMenuGame.page==MM_PLAYERS||sModMenuGame.page==MM_COOPSETUP||sModMenuGame.page==MM_MODESETUP)?sModMenuGame.pick:sModMenuGame.cursor;
 Port_TowerPick(0);
 int storyPage=sModMenuGame.page==MM_STORY;
 int previousPage=sModMenuGame.page;
 int r=mm_step(&sModMenuGame,pressed,repeat,players,sound);
 if(previousPage==MM_MODESETUP||sModMenuGame.page==MM_MODESETUP){ /* round 209: what is asked before the tower, the waves and the rumble */
  ModeSetup &m=sModMenuGame.mode;bool changed=false;
  for(int n=0;n<MO_START;n++){const char *key=MO_KeyName(m.mode,n);if(!*key)continue;
   if(previousPage!=MM_MODESETUP)m.v[n]=MO_Fix(m.mode,n,Port_Setting(key,MO_Default(m.mode,n)));
   else if(Port_Setting(key,MO_Default(m.mode,n))!=m.v[n]){Port_SettingSave(key,m.v[n]);changed=true;}
   sModeSetupView[n].store(m.v[n]);}
  sModeSetupView[MO_N].store(m.mode);
  if(changed&&sModMenuGame.page!=MM_MODESETUP)Port_SettingsWrite();
  if(r)Port_SettingsWrite();
 }
 if(sModMenuGame.page==MM_STORY && previousPage==MM_STORY_SAGAS && !(Port_StorySagaState(stChapters[sModMenuGame.cursor].saga)&2)){sModMenuGame.page=MM_STORY_SAGAS;sModMenuGame.cursor=stChapters[sModMenuGame.cursor].saga;*sound=2;r=0;}
 if(r==42){sStoryFarewellDone.store(false);int ch=-1,z=0,o=Port_StoryLastOutcome(&ch,&z);Port_StoryAcknowledge();r=0;
  /* scene chain already ran before this result screen */} /* chapter 5 -> its interludes */
 if(sModMenuGame.page==MM_STORY&&previousPage!=MM_STORY)sModMenuGame.pick=SDL_clamp(Port_Setting("story_difficulty",1),0,2);
 if(sModMenuGame.page==MM_STORY)sStoryDifficulty.store(sModMenuGame.pick);
 if(storyPage&&sModMenuGame.page!=MM_STORY&&sModMenuGame.page!=MM_STORY_RESULT&&sModMenuGame.page!=MM_STORY_SAGAS&&r!=41)Port_StoryAcknowledge();
 /* Round 188: BT2's story, the tower, the waves and Royal Rumble */
 if(sModMenuGame.page==MM_BT2&&previousPage!=MM_BT2)mod_bt2_page_open();
 if(r==240){
  if(!bt2_has_saga(mm_bt2_saga(sModMenuGame.cursor),34+3*mmBt2First[mm_bt2_saga(sModMenuGame.cursor)])){*sound=2;r=0;}
  else{Port_SettingSave("bt2_part",sModMenuGame.cursor);Port_SettingSave("bt2_level",sModMenuGame.pick);Port_SettingsWrite();Port_ScenarioClear();Port_CoopReset();sModResumePlay=20;}
 }
 if(r>=1&&r<=3&&from>=21&&from<=23)Port_TowerPick(from-20);
 if(r==44){Port_SettingSave("story_density_full",Port_Setting("story_density_full",0)==1?0:1);r=0;}
 if(r==45||r==46){if(r==45&&!Port_StoryHasCheckpoint()){*sound=2;r=0;}else{if(r==46)Port_StoryRestartCheckpoint();else Port_StoryRequestCheckpoint();r=41;}}
 if(r==41&&!mod_story_unlocked(sModMenuGame.cursor)){*sound=2;r=0;} /* clear the previous chapter first */
 if(r==41){Port_SettingSave("story_difficulty",sModMenuGame.pick);Port_ScenarioClear();Port_StoryChoose(SDL_clamp(sModMenuGame.cursor,0,ST_COUNT-1));Port_CoopReset();sModLastPlay=7;sModMenuLaunching=1;return 1;}
 if(sModMenuGame.page==MM_STORY||sModMenuGame.page==MM_STORY_SAGAS)mod_story_publish(sModMenuGame.page==MM_STORY?sModMenuGame.cursor:-1);
 sScenarioVariant.store(sModMenuGame.tour.cursor);
 if(r==40){Port_ScenarioChoose(SC_First(sModMenuGame.pick)+sModMenuGame.cursor,sModMenuGame.tour.cursor);Port_CoopReset();sModLastPlay=5;sModMenuLaunching=1;return 1;}
 if((r>=1&&r<=3)||r==30)Port_ScenarioClear();
 if(r>=100&&r<114){sModMenuSettings.store(r-100,std::memory_order_release);r=0;}
 sModMenuView.store((unsigned)sModMenuGame.page|((unsigned)sModMenuGame.cursor<<8)|((unsigned)sModMenuGame.pick<<16),std::memory_order_release);
 if(sModMenuGame.page==MM_TOURSETUP){const TTSetup &t=sModMenuGame.tour;
  sTourSetupView[0].store(t.config.players);sTourSetupView[1].store(t.config.team_size);sTourSetupView[2].store(t.config.type);sTourSetupView[3].store(t.config.difficulty);
  for(int n=0;n<4;n++)sTourSetupView[4+n].store(t.config.player_team[n]);sTourSetupView[8].store(t.error);sTourSetupView[9].store(t.one_for_all);sTourSetupView[10].store(t.enemies);}
 if(sModMenuGame.page==MM_COOPSETUP){sCoopSetupView[0].store(sModMenuGame.coop.players);for(int n=0;n<4;n++)sCoopSetupView[n+1].store(sModMenuGame.coop.team[n]);}
 if(r>=1&&r<=3){
  if(from==1||from==6){const CoopSetup &c=sModMenuGame.coop;Port_CoopConfigure(c.players,c.team[0],c.team[1],c.team[2],c.team[3],from==6);}
  else Port_CoopReset();
 }
 if(r==30){
  TTConfig cfg=sModMenuGame.tour.config;
  const int rivals=cfg.type==1 && sModMenuGame.tour.one_for_all?sModMenuGame.tour.enemies:0;
  if(rivals){cfg.players=1;cfg.team_size=1;cfg.player_team[0]=0;}
  if(!Port_TagTourBegin(&cfg))return -1;
  Grand_Configure(rivals);
 }
 if(r==202&&sMainBallMask.load(std::memory_order_acquire)!=127){*sound=7;return -1;}
 if(r>=220&&r<226)return r;
 if(r>=200){sModMenuLaunching=1;return r;}
 if((r>=1&&r<=3)||r==30){sModLastPlay=r==30?4:from;sModMenuLaunching=1;return r;}
 return sModMenuGame.page||r==10?-1:0;
}
extern "C" void Port_ModSelectBattleConfig(void){sModMenuSettings.store(12,std::memory_order_release);}
extern "C" int Port_ModMenuReturnFromSelect(void){
 if(Port_ModesFight()==PORT_MODE_NONE||sModLastPlay<0)return 0;
 sModResumePlay=sModLastPlay;return 1;
}
extern "C" void Port_ModMenuReturnFromTournament(void){sModResumePlay=4;}
extern "C" void Port_ModMenuReturnFromStory(void){sModResumePlay=7;}
extern "C" void Port_ModMenuEnterMain(void){
 Port_TagTourCancel();
 Port_ModMenuReset();
 if(sModResumePlay>=0){mm_resume(&sModMenuGame,sModResumePlay);sModResumePlay=-1;if(sModMenuGame.page==MM_BT2)mod_bt2_page_open();if(sModMenuGame.page==MM_STORY){int ch=0,z;
   if(Port_StoryLastOutcome(&ch,&z)!=ST_NONE&&ST_Interlude(ch)){ /* back from an interlude: the next one, or the story list */
    int next=stInterludeNext[ch];Port_StoryAcknowledge();if(next>=0)sModStoryChain=next;ch=ST_INTERLUDE_RETURN;}
   else if(Port_StoryLastOutcome(&ch,&z)!=ST_NONE){
    if(ch==4&&getenv("BT3_STORY_REVIEW_CHAIN")){Port_StoryAcknowledge();sModStoryChain=17;}else sModMenuGame.page=MM_STORY_RESULT;
   }sModMenuGame.cursor=SDL_clamp(ch,0,ST_COUNT-1);sModMenuGame.pick=SDL_clamp(Port_Setting("story_difficulty",1),0,2);sStoryDifficulty.store(sModMenuGame.pick);mod_story_publish();}
  sModMenuView.store((unsigned)sModMenuGame.page|((unsigned)sModMenuGame.cursor<<8)|((unsigned)sModMenuGame.pick<<16),std::memory_order_release);}
 else {sModMenuGame.page=MM_ROOT;sModMenuGame.cursor=0;sModMenuView.store(MM_ROOT,std::memory_order_release);}
}
static SDL_GPUTexture *sModNav,*sModNimbus,*sModCategory,*sModSections,*sModPlayers[4];static bool sModArtTried;
static SDL_GPUTexture *mod_menu_art(const char *name){
 char path[1400];
 const char *esencia = strncmp(name,"esencia-",8)==0 ? getenv("BT3_ESENCIA_TITLE") : nullptr;
 if (esencia && *esencia) snprintf(path,sizeof(path),"%s/%s.rgba",esencia,name);
 else snprintf(path,sizeof(path),"%s/tagteam-ui/%s.rgba",Port_FileRoot(),name);
 FILE *f=fopen(path,"rb");if(!f)return NULL;uint32_t h[2];
 if(fread(h,sizeof(h),1,f)!=1||!h[0]||!h[1]||h[0]>4096||h[1]>4096){fclose(f);return NULL;}
 size_t n=(size_t)h[0]*h[1]*4;uint8_t *p=(uint8_t*)malloc(n);
 if(!p||fread(p,1,n,f)!=n||fgetc(f)!=EOF){free(p);fclose(f);return NULL;}fclose(f);return Ui_Texture(p,h[0],h[1]);
}
static SDL_GPUTexture *ms_art(int,bool);
static void arcade_badge(ImDrawList *d,int id,ImVec2 c,float r){
 static SDL_GPUTexture *tex; static bool attempted;
 if(!attempted){
  attempted=true;
  const char *dir=getenv("BT3_ARCADE_ASSETS");
  char path[1400];
  const char *asset="assets/minijuegos.rgba";
  if(dir&&*dir){
   const int size=snprintf(path,sizeof(path),"%s/minijuegos.rgba",dir);
   if(size>0&&size<(int)sizeof(path))asset=path;
  }
  FILE *f=fopen(asset,"rb");
  if(f){unsigned char *pixels=(unsigned char*)malloc(512*256*4);
   if(pixels&&fread(pixels,1,512*256*4,f)==512*256*4)tex=Ui_Texture(pixels,512,256);
   else free(pixels);fclose(f);}}
 if(!tex){mod_icon_draw(d,MI_PLAY,c,r,IM_COL32_WHITE);return;}
 float u=(id%4)*.25f,v=(id/4)*.5f;
 d->AddImage(ImTextureRef((ImTextureID)(intptr_t)tex),ImVec2(c.x-r,c.y-r),ImVec2(c.x+r,c.y+r),
             ImVec2(u+.00098f,v+.00196f),ImVec2(u+.24902f,v+.49804f));
}
static void ms_random_icon(ImDrawList*,ImVec2,float);
#include "mod_story_page.inc"
#include "mod_scenario_chapters.inc"
#include "mod_scenario_scene.inc"
#include "mod_esencia_menu_ui.inc"
#include "mod_kaio_scene.inc"
static void mod_menu_draw(){
 unsigned view=sModMenuView.load(std::memory_order_acquire);int page=view&255,cursor=(view>>8)&255,pick=(view>>16)&255;
 if(!page||sOpen)return;
 if(page==MM_SCENARIOS||page==MM_CHALLENGES){mod_scenario_scene(page,cursor,pick,sScenarioVariant.load());return;}
 if(page==MM_STORY||page==MM_STORY_RESULT||page==MM_STORY_SAGAS){mod_story_page(sStoryView.load(std::memory_order_acquire),page,cursor);return;}
 if(page==MM_ACHIEVEMENTS){achievement_gallery(cursor);return;}
 if(!sModArtTried){sModArtTried=true;sModNimbus=mod_menu_art("menu-nimbus");for(int n=0;n<4;n++){char name[40];snprintf(name,sizeof(name),"menu-player-%d",n+1);sModPlayers[n]=mod_menu_art(name);}}
 bool es=Port_Setting("mod_language",1)==1;
 static const char *root[2][9]={{"Play","Evolution Z","Character Reference","Dragon Balls","Settings","Online","Challenges & Records","Credits","Return to title"},{"Jugar","Evolución Z","Personajes","Esferas del dragón","Ajustes","En línea","Desafíos y registros","Créditos","Volver al título"}};
 static const char *arcade[2][6]={{"Ki Charge","Fusion Dance","Metal Cooler","Catch Bubbles","Tien’s Copies","Trunks’ Cut"},{"Carga de Ki","Danza de fusión","Metal Cooler","Atrapa a Bubbles","Las copias de Tenshinhan","El corte de Trunks"}};
 static const char *play[2][16]={{"Team Battle","Co-op Battle","Free-for-All","Training","Tag Team Tournament","Scenarios","Co-op Training","Dragon History","Achievements","Spectate","Battle configuration","Minigames","Tower","Waves","Royal Rumble","BT2 Story"},{"Batalla en equipo","Batalla cooperativa","Todos contra todos","Entrenamiento","Torneo Tag Team","Escenarios","Entrenamiento cooperativo","Historia Drag\303\263n","Logros","Observar","Configurar combate","Minijuegos","Torre","Oleadas","Royal Rumble","Historia de BT2"}};
 static const char *spectate[2][2]={{"COM Team Battle","COM Free-for-All"},{"Batalla en equipo COM","Todos contra todos COM"}};
 static const char *settings[2][14]={{"Video","Effects","Audio","Interface","Controls","Cheats","System","Extra fighters","Battle HUD","Fusion","CPU / Training","Struggles","Battle rules","Game options"},{"Video","Efectos","Audio","Interfaz","Controles","Trucos","Sistema","Luchadores extra","HUD de combate","Fusión","CPU / Entrenamiento","Choques","Reglas de combate","Opciones del juego"}};
 static const char *help[2][4]={{"Choose a mode and prepare your next battle.","Configure the native game and your controllers.","Creators and contributors.","Close this menu and return to the original menu."},{"Elige un modo y prepara la siguiente batalla.","Configura el juego y tus controles.","Creadores y colaboradores.","Cierra este menú y vuelve al menú original."}};
 static const char *playHelp[2][12]={{"One player with CPU teammates.","Two to four local players. Choose the player count next.","Every fighter for themselves. One to four local players.","One-player team practice with CPU fighters.","Draft your team and enter the Tag Team Tournament.","Choose a Scenario and trophy route. Read its conditions before fighting.","Two to four players. Assign teams, then choose every fighter.","Follow the story of Dragon Ball, one chapter at a time.","Visit the Trophy Room and discover your next challenge.","Choose the fighters and watch CPU-only battles.","Set the power scale and battle rules before choosing your fighters.","Play for high scores without a time limit."},{"Un jugador con compañeros CPU.","De dos a cuatro jugadores locales. Elige cuántos al continuar.","Todos contra todos. De uno a cuatro jugadores locales.","Entrena con un jugador y equipos de luchadores CPU.","Elige tus equipos y compite en el Torneo Tag Team.","Elige un escenario y un trofeo. Lee sus condiciones antes de combatir.","De dos a cuatro jugadores. Asigna equipos y elige los luchadores.","Recorre la historia de Dragon Ball, capítulo a capítulo.","Visita la sala de trofeos y descubre tu próximo reto.","Elige los luchadores y observa combates entre CPU.","Ajusta la escala de poder y las reglas antes de elegir luchadores.","Juega sin límite de tiempo y supera tus récords."}};
 ImVec2 size=ImGui::GetIO().DisplaySize;float k=size.y/448.f,margin=20*k;
 // Use wide-screen space while preserving readable, height-based text sizes.
 float left=margin,right=size.x-margin,content=(right-left)*.67f;
 if(size.x/size.y<1.5f)content=right-left;
 ImDrawList *dl=ImGui::GetForegroundDrawList();ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 ImVec2 bardockHead(size.x*.816f,size.y*.47f);
 const bool esencia=page==MM_EVOLUTION?rb_kaio_scene(dl,size):esencia_menu_backdrop(dl,size,false,page==MM_ROOT ? &bardockHead : nullptr);
 if(page==MM_EVOLUTION){esencia_weather_stop();content=(right-left)*.60f;}
 if(esencia&&size.x/size.y>=1.5f)content=ImMin(content,550*k);
 if(esencia && page==MM_ROOT && size.x/size.y<1.5f)
     content=ImMin(content,size.x*.79f-left);
 auto text=[&](const char *t,float x,float y,float fs,ImU32 col,float fit){
  if(mod_legacy_text(dl,t,ImVec2(x,y),fs*k,col,fit,false,fs>=20))return;
  fs*=k;float width=font->CalcTextSizeA(fs,10000,0,t).x;if(width>fit)fs*=fit/width;
  dl->AddText(font,fs,ImVec2(x,y),IM_COL32(0,0,0,220),t);dl->AddText(font,fs,ImVec2(x-k,y-k),col,t);
 };
 if(SDL_GPUTexture *brand=mod_brand_texture())dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)brand),ImVec2(left,8*k),ImVec2(left+185*k,70*k));
 unsigned balls=sMainBallMask.load(std::memory_order_acquire);const bool complete=balls==127;float crownW=296*k,crownX=right-crownW;
 static SDL_GPUTexture*ballArt[7]={};static bool ballsLoaded=false;if(!ballsLoaded){ballsLoaded=true;for(int n=0;n<7;n++){char path[64];snprintf(path,sizeof(path),"frontend-v3/dragon-ball-%d",n+1);ballArt[n]=mod_menu_art(path);}}
 double seconds=SDL_GetTicks()*.001;float pulse=.5f+.5f*SDL_sinf((float)seconds*6.2831853f);int owned=0;
 for(int n=0;n<7;n++){bool have=(balls&(1u<<n))!=0;owned+=have;float dx=(n-3)/3.f;ImVec2 c(crownX+(n+.5f)*crownW/7,33*k+dx*dx*8*k);float radius=17*k;
  dl->AddCircleFilled(c,radius+2*k,esencia?IM_COL32(19,10,28,232):IM_COL32(16,21,38,210),40);dl->AddCircle(c,radius+2*k,IM_COL32(185,149,76,150),40,k);
  if(complete){for(int glow=4;glow>=1;glow--)dl->AddCircleFilled(c,radius+(glow*2.5f+pulse*3)*k,IM_COL32(255,195,47,(int)((12+18*pulse)/glow)),48);radius*=1.f+.06f*pulse;}
  if(ballArt[n])dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)ballArt[n]),ImVec2(c.x-radius,c.y-radius),ImVec2(c.x+radius,c.y+radius),ImVec2(0,0),ImVec2(1,1),have?IM_COL32_WHITE:IM_COL32(115,106,89,60));
 }
 char ballLabel[96];snprintf(ballLabel,sizeof(ballLabel),complete?(es?"Invocar a Shenlong":"Invoke Shenron"):(es?"Esferas del dragón  %d / 7":"Dragon Balls  %d / 7"),owned);text(ballLabel,crownX,67*k,complete?15:12,complete?IM_COL32(255,224,101,(int)(190+65*pulse)):IM_COL32(232,211,171,230),crownW-30*k);
 if(complete){const ModPadHint hint[]={{MP_R3,""}};mod_pad_hints(dl,ImVec2(right-29*k,65*k),29*k,k,hint,1,15);if(page==MM_ROOT&&!sOpen&&ImGui::IsMouseClicked(0)&&ImGui::IsMouseHoveringRect(ImVec2(crownX,10*k),ImVec2(right,92*k)))sHomeClick.store(0x1ff);}
 const char *title=page==MM_MODESETUP?play[es][pick-9]:page==MM_BT2?(es?"Historia de Budokai Tenkaichi 2":"Budokai Tenkaichi 2 story"):page==MM_ARCADE?(es?"Minijuegos":"Minigames"):(page==MM_SCENARIOS||page==MM_CHALLENGES)?(es?"Escenarios":"Scenarios"):page==MM_ROOT?(es?"Menú principal":"Main Menu"):page==MM_PLAY?(es?"Jugar":"Play"):page==MM_EVOLUTION?(es?"Evolución Z":"Evolution Z"):page==MM_ONLINE?(es?"En línea":"Online"):page==MM_EXTRAS?(es?"Desafíos y registros":"Challenges & records"):page==MM_SPECTATE?(es?"Observar":"Spectate"):page==MM_COOPSETUP?(es?"Equipos de jugadores":"Player teams"):page==MM_PLAYERS?(es?"Jugadores":"Players"):page==MM_SETTINGS?(es?"Ajustes":"Settings"):page==MM_TOURSETUP?(es?"Torneo Tag Team":"Tag Team Tournament"):(es?"Acerca de / Créditos":"About / Credits");
 text(title,left,76*k,23,esencia?IM_COL32(242,193,113,255):IM_COL32(255,182,55,255),content);dl->AddLine(ImVec2(left,105*k),ImVec2(left+content,105*k),esencia?IM_COL32(203,153,82,170):IM_COL32(249,197,71,210),1.2f*k);
 int count=page==MM_PLAYERS?((pick==1||pick==6)?3:4):mm_count(page);

 if(page==MM_COOPSETUP){
  int humans=sCoopSetupView[0].load();
  for(int n=0;n<=humans;n++){char label[60],value[50]="";float y=(133+39*n)*k;
   if(n<humans){snprintf(label,sizeof(label),es?"Equipo de P%d":"P%d team",n+1);snprintf(value,sizeof(value),es?"Equipo %d":"Team %d",sCoopSetupView[n+1].load()+1);}
   else snprintf(label,sizeof(label),es?"Elegir luchadores":"Choose fighters");
   ImU32 color=n==cursor?IM_COL32(255,220,80,255):IM_COL32(255,255,255,255);
   if(n==cursor)dl->AddLine(ImVec2(left,y+25*k),ImVec2(left+content,y+25*k),IM_COL32(255,218,77,240),1.7f*k);
   text(label,left+8*k,y,17,color,content*.58f);text(value,left+content*.62f,y,17,color,content*.36f);
  }
 }else if(page==MM_MODESETUP){ /* round 209 */
  ModeSetup m={};m.mode=sModeSetupView[MO_N].load();m.cursor=cursor;for(int n=0;n<MO_START;n++)m.v[n]=sModeSetupView[n].load();
  static const char *const label[2][MO_N]={{"Who plays","Players","Floors","On the stage at once","Health between floors","Rivals from","Choose fighters"},{"Quién juega","Jugadores","Pisos","A la vez en el escenario","Vida entre pisos","Rivales de","Elegir luchadores"}};
  static const char *const heal[2][3]={{"Full","Survival: +35%","None: who falls is out"},{"Completa","Supervivencia: +35 %","Ninguna: quien cae queda fuera"}};
  for(int row=0;row<MO_Rows(&m);row++){const int key=MO_Row(&m,row);const float y=(127+34*row)*k;char value[96]="";const int v=m.v[key];
   const char *name=label[es][key];
   if(key==MO_LENGTH&&m.mode==2)name=es?"Oleadas":"Waves";else if(key==MO_LENGTH&&m.mode==3)name=es?"Participantes":"Entrants";
   else if(key==MO_HEAL&&m.mode==2)name=es?"Vida entre oleadas":"Health between waves";
   else if(key==MO_START&&m.v[MO_WHO])name=m.mode==3?(es?"Elegir favorito":"Choose a favourite"):(es?"Elegir el equipo de la CPU":"Choose the CPU's team");
   if(key==MO_WHO)snprintf(value,sizeof(value),"%s",v?(es?"La CPU (yo miro)":"The CPU (I watch)"):(es?"Yo":"I do"));
   else if(key==MO_LENGTH&&!v)snprintf(value,sizeof(value),"%s",es?"Sin fin":"Endless");
   else if(key==MO_HEAL)snprintf(value,sizeof(value),"%s",heal[es][SDL_clamp(v,0,2)]);
   else if(key==MO_SAGA)snprintf(value,sizeof(value),"%s",v?sg_name(v,es):(es?"Todas las sagas":"Every saga"));
   else if(key!=MO_START)snprintf(value,sizeof(value),"%d",v);
   const bool on=row==cursor;const ImU32 color=on?IM_COL32(255,220,80,255):IM_COL32(255,255,255,255);
   if(!sOpen&&!sQuit&&ImGui::IsMouseClicked(ImGuiMouseButton_Left)&&ImGui::IsMouseHoveringRect(ImVec2(left,y-5*k),ImVec2(left+content,y+27*k),false))sHomeClick.store((page<<8)|row,std::memory_order_release);
   if(esencia)esencia_menu_card(dl,left,y-5*k,content,31*k,k,on);
   else if(on)dl->AddLine(ImVec2(left,y+25*k),ImVec2(left+content,y+25*k),IM_COL32(255,218,77,240),1.7f*k);
   text(name,left+12*k,y+1*k,16,color,content*.47f);
   if(*value){char shown[110];snprintf(shown,sizeof(shown),on?"<  %s  >":"%s",value);text(shown,left+content*.5f,y+1*k,16,color,content*.48f);}
  }
 }else if(page==MM_TOURSETUP){
  const char *labels[2][11]={{"Players","Fighters per team","Tournament","CPU difficulty","P1 team","P2 team","P3 team","P4 team","Start team draft","Fight mode","Opponents per round"},{"Jugadores","Luchadores por equipo","Torneo","Dificultad CPU","Equipo P1","Equipo P2","Equipo P3","Equipo P4","Elegir equipos","Modo de pelea","Rivales por ronda"}};
  const char *types[2][5]={{"World Tournament","Big Tournament","Cell Games","Otherworld","Yamcha Games"},{"Torneo Mundial","Gran Torneo","Juegos de Cell","Otro Mundo","Juegos de Yamcha"}};
  const char *levels[2][4]={{"Easy","Normal","Hard","Very hard"},{"Fácil","Normal","Difícil","Muy difícil"}};
  const int type=sTourSetupView[2].load(),individual=sTourSetupView[9].load();
  const int rows=TT_SetupRows(type,individual);
  for(int row=0;row<rows;row++){int n=TT_SetupRow(type,individual,row);
   char value[80]="";int v=sTourSetupView[n].load();float y=(119+(rows==10?24:26)*row)*k;
   if(n==TT_ROW_MODE)snprintf(value,sizeof(value),"%s",individual?"One for all":"Tag Team");
   else if(n==TT_ROW_ENEMIES)snprintf(value,sizeof(value),"%d",v);
   else if(n==0)snprintf(value,sizeof(value),v?"%d":"COM",v);
   else if(n==1)snprintf(value,sizeof(value),"%d",v);
   else if(n==2)snprintf(value,sizeof(value),"%s",types[es][v>=0&&v<5?v:0]);
   else if(n==3)snprintf(value,sizeof(value),"%s",levels[es][v>=0&&v<4?v:1]);
   else if(n<8)snprintf(value,sizeof(value),n-4<sTourSetupView[0].load()?"%d":"--",v+1);
   if(row==cursor)dl->AddLine(ImVec2(left,y+21*k),ImVec2(left+content,y+21*k),IM_COL32(255,218,77,240),1.7f*k);
   ImU32 color=row==cursor?IM_COL32(255,220,80,255):IM_COL32(255,255,255,255);
   text(n==8&&individual?(es?"Elegir luchador":"Choose fighter"):labels[es][n],left+8*k,y,15,color,content*.48f);text(value,left+content*.52f,y,15,color,content*.46f);
  }
 }else if(page==MM_BT2){ /* round 188 */
  const int saga=mm_bt2_saga(cursor),lo=mmBt2First[saga],n=mmBt2First[saga+1]-lo,at=cursor-lo;int won=0;char line[128];
  const bool have=bt2_has_saga(saga,34+3*lo);
  const ImU32 gold=IM_COL32(255,220,80,255),white=IM_COL32(255,255,255,255),dim=IM_COL32(214,200,178,255);
  static const char*const level[2][3]={{"Normal","Hard","Very hard"},{"Normal","Difícil","Muy difícil"}};
  for(int i=0;i<n;i++)won+=Port_Bt2PartDone(lo+i)!=0;
  if(esencia)esencia_menu_card(dl,left,112*k,content,250*k,k,false);
  snprintf(line,sizeof(line),"<  %s  >",es?kBt2SagaEs[saga]:kBt2SagaEn[saga]);text(line,left+12*k,119*k,19,gold,content*.62f);
  snprintf(line,sizeof(line),es?"Superados %d de %d":"Cleared %d of %d",won,n);text(line,left+content*.68f,117*k,12,dim,content*.30f);
  snprintf(line,sizeof(line),es?"Nivel: %s":"Level: %s",level[es][pick<3?pick:0]);text(line,left+content*.68f,132*k,12,dim,content*.30f);
  if(!have)text(es?"No están los datos: se preparan desde tu disco de BT2 (port/tools/bt2/build.py).":"Its data is not here: prepare it from your BT2 disc (port/tools/bt2/build.py).",left+12*k,170*k,14,white,content-24*k);
  else{
   const int shown=ImMin(n,8),top=SDL_clamp(at-shown/2,0,n-shown);
   for(int i=0;i<shown;i++){int c=lo+top+i;float y=(156+25*i)*k;const bool on=c==cursor;const char*name=Port_Bt2PartName(c);int done=Port_Bt2PartDone(c);
    if(!sOpen&&!sQuit&&ImGui::IsMouseClicked(ImGuiMouseButton_Left)&&ImGui::IsMouseHoveringRect(ImVec2(left,y-3*k),ImVec2(left+content,y+21*k),false))sHomeClick.store((page<<8)|c,std::memory_order_release);
    if(on){dl->AddRectFilled(ImVec2(left+6*k,y-3*k),ImVec2(left+content-6*k,y+21*k),IM_COL32(255,208,73,34),4*k);dl->AddLine(ImVec2(left+6*k,y+21*k),ImVec2(left+content-6*k,y+21*k),IM_COL32(255,218,77,240),1.5f*k);}
    snprintf(line,sizeof(line),"%d. %s",top+i+1,name&&*name?name:(es?"Capítulo":"Chapter"));text(line,left+14*k,y,15,on?gold:white,content*.70f);
    if(done){snprintf(line,sizeof(line),es?"Superado: %s":"Cleared: %s",level[es][SDL_clamp(done-1,0,2)]);text(line,left+content*.75f,y+2*k,11,dim,content*.22f);}
   }
   if(n>shown){float a=156*k,b=(156+25*shown-4)*k,h=(b-a)*shown/n,y=a+(b-a-h)*top/(n-shown);dl->AddRectFilled(ImVec2(left+content-4*k,a),ImVec2(left+content-2*k,b),IM_COL32(120,96,66,150));dl->AddRectFilled(ImVec2(left+content-4*k,y),ImVec2(left+content-2*k,y+h),gold);}
  }
 }else if(page==MM_CREDITS){
  text("Tag Team Mod - Real Power Scale",left+12*k,142*k,20,IM_COL32(255,235,204,255),content-24*k);
  for(int i=0;i<3;i++){
   char title[160];snprintf(title,sizeof(title),"%s: %s",es?kModCreditRolesEs[i]:kModCreditRoles[i],kModCreditNames[i]);
   text(title,left+12*k,(177+43*i)*k,16,IM_COL32(255,220,80,255),content-24*k);
   text(kModCreditUrls[i],left+12*k,(196+43*i)*k,10,IM_COL32(255,235,204,255),content-24*k);
  }
  text(es?"Pruebas y colaboración":"Testing and feedback",left+12*k,342*k,12,IM_COL32(255,220,80,255),content-24*k);
  text("Tenkaichi3Decomp - z3xox and contributors",left+12*k,326*k,11,IM_COL32(255,235,204,255),content-24*k);
  text(kModThanks[es?1:0],left+12*k,308*k,12,IM_COL32(255,235,204,255),content-24*k);
  text(kModTesterNames,left+12*k,357*k,13,IM_COL32(255,235,204,255),content-24*k);
  char renderCredit[160];snprintf(renderCredit,sizeof(renderCredit),"%s: %s",es?kModCreditRolesEs[4]:kModCreditRoles[4],kModCreditNames[4]);
  text(renderCredit,left+12*k,380*k,16,IM_COL32(255,220,80,255),content-24*k);
 }else{
  int columns=mm_columns(page),rows=(count+columns-1)/columns;float gap=(rows>5?8:14)*k,w=(content-14*k*(columns-1))/columns,h=(235*k-gap*(rows-1))/rows;
  for(int i=0;i<count;i++){
   float x=left+(i%columns)*(w+14*k),y=122*k+(i/columns)*(h+gap);bool selected=i==cursor;
   if(!sOpen&&!sQuit&&ImGui::IsMouseClicked(ImGuiMouseButton_Left)&&ImGui::IsMouseHoveringRect(ImVec2(x,y),ImVec2(x+w,y+h),false))sHomeClick.store((page<<8)|i,std::memory_order_release);bool compact=page==MM_SETTINGS||rows>=4;
   // Beta8 style: floating labels and a Nimbus underline, no opaque card backs.
   if(esencia)esencia_menu_card(dl,x,y,w,h,k,selected);
   else if(selected){dl->AddRectFilled(ImVec2(x,y),ImVec2(x+w,y+h),IM_COL32(255,208,73,22),4*k);dl->AddLine(ImVec2(x,y+h-3*k),ImVec2(x+w,y+h-3*k),IM_COL32(255,218,77,240),1.7f*k);}
   float bob=selected&&!esencia?(float)SDL_sin(SDL_GetTicks()*.004)*2*k:0;
   int symbol=MI_PLAY;
   if(page==MM_ROOT){static const int ids[]={MI_PLAY,MI_FUSION,MI_EXTRAS,MI_PLAY,MI_SYSTEM,MI_CONTROLS,MI_TROPHY,MI_CREDITS,MI_RETURN};symbol=ids[mm_root_id(i)];}
   else if(page==MM_PLAY){static const int ids[]={MI_TEAM,MI_COOP,MI_FFA,MI_TRAINING,MI_TROPHY,MI_STORY,MI_TRAINING,MI_DRAGON_HISTORY,MI_ACHIEVEMENTS,MI_FFA,MI_SYSTEM,MI_PLAY,MI_TROPHY,MI_STRUGGLES,MI_FFA,MI_DRAGON_HISTORY};symbol=ids[mm_play_id(i)];}
   else if(page==MM_EVOLUTION)symbol=i?MI_EXTRAS:MI_FUSION;
   else if(page==MM_SPECTATE)symbol=i?MI_FFA:MI_TEAM;
   else if(page==MM_SETTINGS)symbol=i==10?MI_TRAINING:i==11?MI_STRUGGLES:i==12?MI_TEAM:i==13?MI_SYSTEM:MI_VIDEO+i;
   else if(page==MM_PLAYERS)symbol=MI_COOP;
   if(page==MM_PLAYERS&&i+((pick==1||pick==6)?2:1)>=1&&i+((pick==1||pick==6)?2:1)<=4&&sModPlayers[i+((pick==1||pick==6)?2:1)-1]){int humans=i+((pick==1||pick==6)?2:1);dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)sModPlayers[humans-1]),ImVec2(x+7*k,y+7*k),ImVec2(x+63*k,y+35*k));}
   else if(page==MM_ARCADE||(page==MM_PLAY&&mm_play_id(i)==11))arcade_badge(dl,page==MM_PLAY?0:i+1,ImVec2(x+(compact?23:31)*k,y+h*.5f+bob),compact?SDL_min(18*k,h*.44f):24*k);
   else mod_icon_draw(dl,symbol,ImVec2(x+(compact?23:31)*k,y+(compact?h*.5f:27*k)+bob),(compact?SDL_min(15*k,h*.43f):22*k),selected?IM_COL32(255,215,87,255):IM_COL32(255,239,210,255));
   char player[40];snprintf(player,sizeof(player),es?"%d jugadores":"%d players",i+((pick==1||pick==6)?2:1));if(page==MM_PLAYERS&&i==0&&pick!=1&&pick!=6)snprintf(player,sizeof(player),es?"1 jugador":"1 player");
   const char *label=page==MM_ARCADE?arcade[es][i]:page==MM_ROOT?root[es][mm_root_id(i)]:page==MM_PLAY?play[es][mm_play_id(i)]:page==MM_SPECTATE?spectate[es][i]:page==MM_EVOLUTION?(i?(es?"Tienda Z":"Z Shop"):(es?"Personalizar luchadores":"Customize fighters")):page==MM_ONLINE?(i?"Tenkaichi Budokai Online":es?"Partida en línea":"Online match"):page==MM_EXTRAS?(i?(es?"Archivo de Bulma":"Bulma’s archive"):(es?"Batalla definitiva":"Ultimate Battle")):page==MM_SETTINGS?settings[es][i]:player;
   text(label,x+(page==MM_ARCADE?62:compact?46:8)*k,y+(page==MM_ARCADE?h*.5f-8*k:compact?h*.5f-7*k:h-30*k),compact?14:17,selected?IM_COL32(255,220,80,255):IM_COL32(255,255,255,255),w-(compact?54:18)*k);
   if(selected&&!esencia&&sModNimbus)dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)sModNimbus),ImVec2(x+w-41*k,y+h-22*k+bob),ImVec2(x+w,y+h+bob));
  }
 }
 float banner=374*k;
 if(esencia){
  dl->AddRectFilled(ImVec2(left,banner),ImVec2(right,419*k),IM_COL32(18,11,28,247),5*k);
  dl->AddRect(ImVec2(left,banner),ImVec2(right,419*k),IM_COL32(177,133,80,157),5*k,ImMax(1.f,k));
 }else{
  dl->AddRectFilled(ImVec2(0,banner),ImVec2(size.x,426*k),IM_COL32(120,68,27,145));
  dl->AddLine(ImVec2(margin,banner),ImVec2(right,banner),IM_COL32(246,191,57,230),k);
 }
 char modeLine[200];const int entry=page==MM_PLAY?mm_play_id(cursor):page==MM_MODESETUP?pick-9:0;
 if(page==MM_MODESETUP&&sModeSetupView[MO_WHO].load())snprintf(modeLine,sizeof(modeLine),"%s",es?"Todos los controla la CPU y avanza sola. L3 cambia la cámara; L1 y R1, de luchador.":"The CPU plays everybody and goes on by itself. L3 changes the view; L1 and R1, the fighter.");
 else if(entry==12)snprintf(modeLine,sizeof(modeLine),es?"Elige tu equipo y sube %d pisos, con un jefe cada 5. Récord: piso %d.":"Pick your team and climb %d floors, a boss every 5th. Best: floor %d.",MO_Fix(1,MO_LENGTH,Port_Setting("tower_floors",10)),Port_Setting("tower_best",0));
 else if(entry==13)snprintf(modeLine,sizeof(modeLine),es?"Rivales cada vez más fuertes y más numerosos, hasta que caigas. Récord: oleada %d.":"More and stronger rivals each time, until you fall. Best: wave %d.",Port_Setting("waves_best",0));
 else if(entry==14)snprintf(modeLine,sizeof(modeLine),es?"Todos contra todos: a cada rival que cae lo releva otro. Participantes: %d.":"Free-for-all: every rival who falls is relieved by another. Entrants: %d.",MO_Fix(3,MO_LENGTH,Port_Setting("rumble_entrants",20)));
 else snprintf(modeLine,sizeof(modeLine),"%s",es?"Los combates y las escenas de Budokai Tenkaichi 2, saga a saga.":"The fights and scenes of Budokai Tenkaichi 2, saga by saga.");
 const char *description=page==MM_BT2?(es?"Escena, combate y escena, como en BT2. El nivel es la dificultad de los rivales.":"Scene, fight and scene, as in BT2. The level is how well the rivals play."):entry>=12?modeLine:page==MM_ARCADE?(es?"Modo libre · START para volver":"Free play · START to return"):(page==MM_SCENARIOS||page==MM_CHALLENGES)?(es?"Elige tu batalla y descubre qué hace falta para conquistar su trofeo.":"Choose your battle and discover what it takes to claim its trophy."):page==MM_COOPSETUP?(es?"Izquierda/derecha: equipo. Cada jugador elige su luchador; el líder elige los CPU.":"Left/right: team. Each player picks their fighter; the team leader picks CPU partners."):page==MM_TOURSETUP?(sTourSetupView[8].load()?(es?"Demasiados jugadores en un equipo. Aumenta su tamaño o sepáralos.":"Too many players on one team. Increase team size or split the players."):(es?"Arriba/abajo: opción. Izquierda/derecha: cambiar. Cada jugador elige su luchador.":"Up/down: option. Left/right: change. Each player drafts their own fighter.")):page==MM_ROOT?(es?"Tu próxima aventura comienza aquí.":"Your next adventure starts here."):page==MM_EVOLUTION?(es?"Prepara tus conjuntos de Potaras o visita la tienda.":"Prepare your Potara presets or visit the shop."):page==MM_PLAY?playHelp[es][mm_play_id(cursor)]:page==MM_SPECTATE?(es?"Elige los equipos y observa. Todos los luchadores serán controlados por la CPU.":"Choose the fighters and watch. Every fighter is controlled by the CPU."):page==MM_SETTINGS?(es?"Configura esta categoría y guarda tus ajustes.":"Configure this category and save your settings."):page==MM_PLAYERS?(es?"Elige cuántos jugadores humanos participan.":"Choose how many human players participate."):(es?"Se conservan los créditos originales al iniciar el juego.":"Original creator credits remain in the full startup sequence.");
 const char *spoken=page==MM_ROOT && esencia?bardock_caption(sBardockLine.load(std::memory_order_acquire),es):nullptr;
 if(spoken && size.x/size.y>=1.5f){
    auto *body=ImGui::GetFont();
    float fs=12*k, wrap=ImMin(size.x*.29f,208*k);
    ImVec2 measure=body->CalcTextSizeA(fs,FLT_MAX,wrap,spoken);
    float width=measure.x+18*k,height=measure.y+14*k;
    float headX=bardockHead.x;
    float x=ImClamp(headX-width*.5f,margin,right-width);
    float bottom=bardockHead.y-9*k;
    ImU32 panel=IM_COL32(20,25,38,236);
    dl->AddRectFilled(ImVec2(x,bottom-height),ImVec2(x+width,bottom),panel,5*k);
    float tail=ImClamp(headX,x+8*k,x+width-8*k);
    dl->AddTriangleFilled(ImVec2(tail-4*k,bottom),ImVec2(tail+4*k,bottom),ImVec2(tail,bottom+5*k),panel);
    dl->AddText(body,fs,ImVec2(x+9*k,bottom-height+7*k),IM_COL32(251,248,238,255),spoken,nullptr,wrap);
 }
 char compactCaption[160];
 if(spoken && size.x/size.y<1.5f){
    snprintf(compactCaption,sizeof(compactCaption),"Bardock · %s",spoken);
    description=compactCaption;
 }
 text(description,margin+8*k,388*k,15,IM_COL32(255,248,230,255),right-margin-16*k);
 const ModPadHint hints[]={{MP_DPAD,es?"Elegir":"Choose"},{MP_CROSS,es?"Abrir":"Open"},{MP_TRIANGLE,es?"Volver":"Back"},{MP_SELECT,es?"Inicio":"Home"},{MP_LR,es?"Cambiar guerrero":"Change fighter"}};
 if(page==MM_MODESETUP){const ModPadHint setup[]={{MP_UD,es?"Opción":"Option"},{MP_LR,es?"Cambiar":"Change"},{MP_CROSS,es?"Empezar":"Start"},{MP_TRIANGLE,es?"Volver":"Back"}};
  mod_pad_hints(dl,ImVec2(left,430*k),right-left,k,setup,4,12);return;}
 if(page==MM_BT2){const ModPadHint story[]={{MP_UD,es?"Capítulo":"Chapter"},{MP_LR,"Saga"},{MP_SQUARE,es?"Nivel":"Level"},{MP_CROSS,es?"Jugar":"Play"},{MP_TRIANGLE,es?"Volver":"Back"}};
  mod_pad_hints(dl,ImVec2(left,430*k),right-left,k,story,5,12);return;}
 bool variant=page==MM_CHALLENGES&&(SC_First(pick)+cursor==14||SC_First(pick)+cursor==16);
 mod_pad_hints(dl,ImVec2(left,430*k),right-left,k,hints,variant?5:4,12);

}
