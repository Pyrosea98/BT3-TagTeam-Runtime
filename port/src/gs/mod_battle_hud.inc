#include "mod_power_display.h"
// Port of our ring/hexagon/compact battle gauges. Native-resolution vector drawing;
// portraits are exact original costume pixels. No gameplay writes on this thread.
#include "fight_panels.h"
#include "mod_hud_trails.h"
static HtState sMhTrail[FP_ACTORS];
#include <math.h>
#include <chrono>
struct MhTiming {
 bool on;std::chrono::steady_clock::time_point start;
 MhTiming(){static bool enabled=getenv("BT3_HUD_PROFILE")!=nullptr;on=enabled;if(on)start=std::chrono::steady_clock::now();}
 ~MhTiming(){if(!on)return;static unsigned count;static long long total,peak;
  auto ns=std::chrono::duration_cast<std::chrono::nanoseconds>(std::chrono::steady_clock::now()-start).count();
  total+=ns;if(ns>peak)peak=ns;if(++count==240){fprintf(stderr,"bt3: hud-profile draw-build avg_us=%lld peak_us=%lld samples=%u (CPU only)\n",total/count/1000,peak/1000,count);count=0;total=peak=0;}}
};
struct MhConfig {float background;bool portraits,owner,countdown,timer,es;int controls;};
static MhConfig sMhConfig;
extern "C" int Port_IsBeta25(void); /* plat_beta25.c */
extern "C" int Port_Beta8PortraitFileId(int chara,int costume);
extern "C" int Port_Beta8HudCostume(int chara,int costume); /* plat_beta8.c: -1 = costume variant */
extern "C" int MenuLabels_PortraitRgba(const void*,size_t,unsigned char**,int*,int*);
struct MhPortrait {int key,stamp;SDL_GPUTexture *tex;bool stock;};
static MhPortrait sMhPortrait[48];static int sMhStamp;
static SDL_GPUTexture *mh_portrait(int cid,int costume,bool *stock=nullptr){
 /* Same costume the model loads (separated-fighter slots, reused models); costume variants
    (mods/pak3us3 11000+) have no small chip, so they go straight to the large portrait. */
 if(cid==736){cid=459;costume=0;}else if(cid==727){cid=96;costume=0;}else if(cid==728){cid=91;costume=0;}else if(cid==793){cid=93;costume=0;} /* round 29c */
 /* round 27aq: Mecha Freezer (100%) = the stock Mecha Freezer, also its chip */
 int hudCostume=Port_Beta8HudCostume(cid,costume),variant=hudCostume<0;
 if(!variant)costume=hudCostume;
 int key=cid*256+(costume&255)+1,slot=0;char path[700];uint32_t shape[2];FILE *f;uint8_t *rgba;
 for(int i=0;i<48;i++){if(sMhPortrait[i].key==key){sMhPortrait[i].stamp=sMhStamp;if(stock)*stock=sMhPortrait[i].stock;return sMhPortrait[i].tex;}if(sMhPortrait[i].stamp<sMhPortrait[slot].stamp)slot=i;}
 if(sMhPortrait[slot].tex)Ui_TextureFree(sMhPortrait[slot].tex);
 sMhPortrait[slot]={key,sMhStamp,NULL,false};
 for(int k=0;k<3&&!Port_IsBeta25()&&!variant;k++){ /* (the beta8 portraits are the Beta 8 roster's) */
  if(k==0&&cid==59&&costume!=0)continue;
  if(k==0)snprintf(path,sizeof(path),"%s/beta8/custom-small-portraits/%03d.rgba",Port_FileRoot(),cid);
  else snprintf(path,sizeof(path),"%s/beta8/small-portraits/%03d-%d.rgba",Port_FileRoot(),cid,k==2?0:costume);
  f=fopen(path,"rb");if(!f)continue;
  if(fread(shape,4,2,f)!=2||shape[0]!=shape[1]||(shape[0]<32||shape[0]>512||(shape[0]&(shape[0]-1)))){fclose(f);continue;}
  size_t bytes=(size_t)shape[0]*shape[1]*4;
  rgba=(uint8_t*)SDL_malloc(bytes);if(!rgba){fclose(f);break;}
  if(fread(rgba,1,bytes,f)!=bytes||fgetc(f)!=EOF){SDL_free(rgba);fclose(f);continue;}
  fclose(f);sMhPortrait[slot].tex=Ui_Texture(rgba,shape[0],shape[1]);sMhPortrait[slot].stock=k>=1;break;
 }
 if(!sMhPortrait[slot].tex&&cid>=0&&cid<2048){ /* also variants and Beta 2.5 standalone (165..252) */
  int pid=Port_Beta8PortraitFileId(cid,costume);
  if(pid>=0){
   unsigned volume=((unsigned)pid>>24)&15,entry=(unsigned)pid&0xffffff;
   if(volume>=3&&volume<=7){
    const char*dir=volume==3?"pak3us3":volume==4?"pak3us4":volume==6?"p25_1":volume==7?"p25_2":"dlc";
    FILE*df=nullptr;
    if(volume==3){snprintf(path,sizeof(path),"%s/mods/pak3us3/%05u.bin",Port_FileRoot(),entry);df=fopen(path,"rb");}
    if(!df){snprintf(path,sizeof(path),"%s/%s/%05u.bin",Port_FileRoot(),dir,entry);df=fopen(path,"rb");}
    if(df){
     fseek(df,0,SEEK_END);long n=ftell(df);rewind(df);
     if(n>0&&n<=16*1024*1024){
      auto*raw=(unsigned char*)malloc(n);
      if(raw){
       if(fread(raw,1,n,df)==(size_t)n){
        unsigned char*p=nullptr;int w=0,h=0;
        if(MenuLabels_PortraitRgba(raw,n,&p,&w,&h)){sMhPortrait[slot].tex=Ui_Texture(p,w,h);sMhPortrait[slot].stock=true;}
       }
       free(raw);
      }
     }
     fclose(df);
    }
   }
  }
 }
 if(stock)*stock=sMhPortrait[slot].stock;return sMhPortrait[slot].tex;
}
static float mh_clamp(float x,float a=0,float b=1){return x<a?a:x>b?b:x;}
static ImVec2 mh_mix(ImVec2 a,ImVec2 b,float t){return ImVec2(a.x+(b.x-a.x)*t,a.y+(b.y-a.y)*t);}
static ImU32 mh_health(int layers,int alpha=242){int n=layers+1;if(n<2)return IM_COL32(245,41,31,alpha);switch((n-2)%4){case 0:return IM_COL32(255,148,41,alpha);case 1:return IM_COL32(245,214,46,alpha);case 2:return IM_COL32(51,232,97,alpha);default:return IM_COL32(46,199,240,alpha);}}

static void mh_arc(ImDrawList *d,ImVec2 c,float r,float a,float b,ImU32 col,float thick){if(b<=a)return;int segments=(int)ceilf((b-a)*sqrtf(fmaxf(r,1.f))*.65f);if(segments<6)segments=6;if(segments>36)segments=36;d->PathArcTo(c,r,a,b,segments);d->PathStroke(col,0,thick);}
static void mh_line_track(ImDrawList *d,const ImVec2 *p,int n,float a,float b,ImU32 col,float width){
 for(int i=0;i<n-1;i++){float lo=(float)i/(n-1),hi=(float)(i+1)/(n-1);float x=mh_clamp((a-lo)/(hi-lo)),y=mh_clamp((b-lo)/(hi-lo));if(y>x)d->AddLine(mh_mix(p[i],p[i+1],x),mh_mix(p[i],p[i+1],y),col,width);}
}
static void mh_text(ImDrawList *d,ImVec2 p,float size,ImU32 col,const char *text,bool centre=false,float maxW=0){
 if(mod_legacy_text(d,text,p,size,col,maxW,centre))return;
 ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();ImVec2 t=font->CalcTextSizeA(size,10000,0,text);
 if(maxW>0&&t.x>maxW){size*=maxW/t.x;t=font->CalcTextSizeA(size,10000,0,text);}if(centre)p.x-=t.x*.5f;
 d->AddText(font,size,ImVec2(p.x+1,p.y+1),IM_COL32(0,5,15,220),text);d->AddText(font,size,p,col,text);
}
// Small inward brackets, kept clear of the portrait, health and Ki tracks.
static void mh_target(ImDrawList *d,ImVec2 c,float r){
 float k=r/17, gap=6*k, arm=3*k, half=3.5f*k;
 for(int side=-1;side<=1;side+=2){
  float tip=c.x+side*(r+gap),outer=tip+side*arm;
  ImVec2 a(outer,c.y-half),b(tip,c.y),e(outer,c.y+half);
  d->AddLine(a,b,IM_COL32(5,16,28,160),2.5f*k);
  d->AddLine(b,e,IM_COL32(5,16,28,160),2.5f*k);
  d->AddLine(a,b,IM_COL32(255,219,120,210),1.1f*k);
  d->AddLine(b,e,IM_COL32(255,219,120,210),1.1f*k);
 }
}
/* Round 115: each form family's colours (dark end, bright end) and its effect over the bar: 0 none, 1 sparks, 2 embers,
   3 shimmer, 4 pulse, 5 heat. */
struct MhWearLook{unsigned char r0,g0,b0,r1,g1,b1,fx;};
static const MhWearLook kMhWear[27]={
 {235,150,0,255,215,90,0},   /* 0 amber */
 {235,175,10,255,238,120,0}, /* 1 SSJ gold */
 {235,170,0,255,245,150,1},  /* 2 SSJ2 gold, sparks */
 {225,130,0,255,225,80,1},   /* 3 SSJ3 deep gold, sparks */
 {170,10,45,255,95,105,2},   /* 4 God crimson, embers */
 {10,110,235,120,235,255,3}, /* 5 Blue cyan, shimmer */
 {150,160,195,250,252,255,3},/* 6 Ultra Instinct silver, shimmer */
 {95,20,170,215,130,255,2},  /* 7 Ultra Ego / Black purple, embers */
 {175,10,10,255,90,50,5},    /* 8 Kaioken red, heat */
 {200,140,10,255,248,190,3}, /* 9 Golden metal, shimmer */
 {120,55,25,215,125,60,4},   /* 10 Oozaru brown, pulse */
 {165,40,150,255,120,230,4}, /* 11 100 % / muscle magenta, pulse */
 {25,150,70,160,255,150,4},  /* 12 Cell / Dai Ni green, pulse */
 {20,120,240,255,80,60,5},   /* 13 Blue Kaioken blue to red, heat */
 {150,10,30,255,150,90,2},   /* 14 round 119: SSJ4 crimson fur, embers */
 {40,170,30,225,255,110,1},  /* 15 Legendary green, sparks */
 {200,40,120,255,170,220,3}, /* 16 Rose pink, shimmer */
 {120,110,190,250,245,255,3},/* 17 Ultimate / Mystic white-violet, shimmer */
 {230,90,10,255,190,90,4},   /* 18 Orange, pulse */
 {140,140,155,255,90,90,2},  /* 19 Beast silver-red, embers */
 {220,60,10,255,220,150,5},  /* 20 Jiren / full power orange-red, heat */
 {165,28,92,255,148,206,4},  /* 21 round 126: absorbed Buu pink, pulse */
 {12,92,98,120,245,224,3},   /* 22 full control teal, shimmer */
 {64,86,128,232,242,255,3},  /* 23 unlocked potential steel-white, shimmer */
 {118,84,34,242,226,178,2},  /* 24 Gas bone and gold, embers */
 {38,16,108,178,126,255,1},  /* 25 Babidi's power indigo, sparks */
 {42,66,104,198,224,248,5},  /* 26 fifth form ice, heat */
};
static float mh_hash(float x){float s=sinf(x*12.9898f)*43758.5453f;return s-floorf(s);}
/* the effect over a state bar's fill (lo..fe): small, under 2 px of the bar, never over the text */
static void mh_bar_fx(ImDrawList *d,int fx,ImVec2 lo,float fe,float H,float k,float t,int actor,ImU32 hot,float alpha){
 float w=fe-lo.x;int A=(int)(255*alpha);if(w<2*k||fx<=0)return;
 if(fx==1){ /* sparks: two short zigzags that flicker along the fill */
  for(int j=0;j<2;j++){float ph=floorf(t*9+j*3.7f+actor);if(mh_hash(ph+j)<.45f)continue;float x=lo.x+w*mh_hash(ph*1.7f+j),y=lo.y-1.5f*k;
   ImVec2 p0(x,y-2.6f*k),p1(x+1.6f*k,y-.8f*k),p2(x-.6f*k,y+.4f*k),p3(x+1.2f*k,y+H+1.2f*k);
   d->AddLine(p0,p1,IM_COL32(255,255,210,A),1.1f*k);d->AddLine(p1,p2,IM_COL32(255,255,210,A),1.1f*k);d->AddLine(p2,p3,IM_COL32(255,250,170,(int)(A*.8f)),1.f*k);}}
 else if(fx==2||fx==5){ /* embers / heat: specks rising off the fill */
  for(int j=0;j<4;j++){float life=fmodf(t*(fx==5?1.4f:.9f)+j*.27f+actor*.13f,1.f),x=lo.x+w*mh_hash((float)j*7.1f+floorf(t*(fx==5?1.4f:.9f)+j*.27f+actor*.13f)),y=lo.y-life*7*k;
   d->AddCircleFilled(ImVec2(x,y),(fx==5?1.1f:.9f)*k*(1-life*.5f),(hot&0x00FFFFFFu)|((ImU32)(A*(1-life))<<24),6);}}
 else if(fx==3){ /* shimmer: a bright band sweeping the fill */
  float x=lo.x+fmodf(t*.55f+actor*.21f,1.4f)*w-w*.2f,bw=w*.18f;if(x+bw>lo.x&&x<fe){float a0=x<lo.x?lo.x:x,a1=x+bw>fe?fe:x+bw;
   d->AddRectFilledMultiColor(ImVec2(a0,lo.y),ImVec2(a1,lo.y+H),IM_COL32(255,255,255,0),IM_COL32(255,255,255,(int)(A*.55f)),IM_COL32(255,255,255,(int)(A*.55f)),IM_COL32(255,255,255,0));}}
 else if(fx==4){ /* pulse: the fill breathes */
  float p=.5f+.5f*sinf(t*4+actor);d->AddRectFilled(lo,ImVec2(fe,lo.y+H),IM_COL32(255,255,255,(int)(A*.16f*p)),2*k);}
}
#include "hud_r129.h" /* Round 129 */
static HudR129 mh_frame(const FpActor &a);
static void mh_wear_line(ImDrawList *d,const FpActor &a,float cx,float y,float k,float t);
#include "mod_battle_hud_frames.inc" /* round 160 */
#include "mod_battle_hud_wheel.inc" /* round 124 */
#include "mod_battle_hud_beerus.inc" /* round 214 */
/* Round 119: a mechanic's bar (Port_MechHud): the wear bar's frame, the character's / form's colours and effect, its
   name, value and the power it gives; a top (Moro 450, Ego 200) fills once, the rest count laps of 100 (each lap a
   brighter ring of marks). */
#include "hud_r129.h" /* Round 129 */
struct MhMechLook{unsigned char r0,g0,b0,r1,g1,b1,fx;};
static const MhMechLook kMhGohan[6]={{255,110,20,255,190,90,2},{215,120,15,255,215,110,2},{40,95,185,140,210,255,1},{170,60,25,255,150,85,2},{165,175,205,250,252,255,3},{140,20,75,255,130,190,1}}; /* round 129: child, teen, Future, adult, Ultimate, Beast */
/* Round 129: the form's stamina as a thin line under the bar of the mechanic (or the Kaioken). */
static void mh_wear_line(ImDrawList *d,const FpActor &a,float cx,float y,float k,float t){
 const float W=58*k,H=2*k;float f=mh_clamp(a.wearBar/1000.f),x=cx-W*.5f;const MhWearLook &L=kMhWear[a.wearStyle>=0&&a.wearStyle<27?a.wearStyle:0];bool blink=a.wearWarn==2&&fmodf(t,.44f)<.22f;
 ImVec2 o[16];const int on=mh_outline(MH_PLAIN,ImVec2(x,y),ImVec2(x+W,y+H),.9f*k,k,o);mh_poly(d,o,on,IM_COL32(8,6,12,215),a.wearWarn==2?IM_COL32(255,80,80,230):IM_COL32(L.r1,L.g1,L.b1,150),.55f*k); /* round 160 */
 if(f>0){const ImU32 hc=a.wearWarn==2?IM_COL32(255,60,60,blink?140:255):a.wearWarn==1?IM_COL32(255,150,50,250):IM_COL32(L.r1,L.g1,L.b1,235),lc=a.wearWarn?hc:IM_COL32(L.r0,L.g0,L.b0,235);d->AddRectFilledMultiColor(ImVec2(x,y),ImVec2(x+W*f,y+H),lc,hc,hc,lc);d->AddRectFilled(ImVec2(x,y),ImVec2(x+W*f,y+H*.4f),IM_COL32(255,255,255,70));}
 if(a.wearWarn==2)mh_text(d,ImVec2(cx+W*.5f+4*k,y-3*k),7*k,IM_COL32(255,70,70,blink?150:255),"!",true);
}
static HudR129 mh_frame(const FpActor &a){return hud_r129(Port_Setting("hud_one_frame",1),a.mechKind,a.kaioken,a.kaiokenLock>0,a.kaiokenTension,a.wearBar,a.wearWarn);}
static const char *mh_wear_text(int which,bool es){return which==HUD_R129_WEAR_CRIT?(es?"¡FORMA AL LÍMITE!":"FORM GIVING WAY!"):(es?"FORMA AL LÍMITE":"FORM AT ITS LIMIT");}
static const MhMechLook kMhMech[15][3]={
 {{0,0,0,0,0,0,0},{0,0,0,0,0,0,0},{0,0,0,0,0,0,0}},
 {{70,25,120,170,255,120,2},{20,110,105,150,255,210,2},{95,150,20,235,255,140,4}},      /* Moro: old (purple->green), young, full power */
 {{120,10,20,255,190,60,2},{150,20,40,255,120,90,5},{110,0,60,255,90,200,2}},            /* Gomah: base, demon, Eye */
 {{25,120,40,170,255,120,4},{40,170,30,235,255,120,1},{0,0,0,0,0,0,0}},                  /* Broly: moderate (green), Legendary (green, sparks) */
 {{90,20,150,235,120,255,2},{0,0,0,0,0,0,0},{0,0,0,0,0,0,0}},                            /* Ultra Ego */
 {{200,200,200,255,236,120,3},{220,40,30,255,230,120,5},{0,0,0,0,0,0,0}},                /* Saitama: normal (white->gold), Serious (red) */
 {{90,140,30,200,255,90,4},{40,150,200,180,255,255,3},{160,160,200,255,255,255,3}},      /* Shaggy: low %, 50 %, 100 % */
 {{30,120,80,140,255,200,2},{70,60,90,160,140,190,0},{0,0,0,0,0,0,0}},                    /* round 124: Hildegarn (spectral green), cracked (dim violet) */
 {{0,0,0,0,0,0,0},{0,0,0,0,0,0,0},{0,0,0,0,0,0,0}},                                       /* round 129: Gohan (kMhGohan) */
 {{120,40,150,240,110,185,2},{0,0,0,0,0,0,0},{0,0,0,0,0,0,0}},                           /* round 129: Black (violet -> rose) */
 {{20,110,60,225,255,235,2},{150,40,20,255,190,90,5},{0,0,0,0,0,0,0}},                   /* round 148: Kebia (green -> white), its core running out */
 {{120,95,40,255,225,130,3},{200,150,40,255,250,210,5},{0,0,0,0,0,0,0}},                 /* round 149: the wheel (bronze -> gold), alight */
 {{200,140,30,255,236,150,3},{0,0,0,0,0,0,0},{0,0,0,0,0,0,0}},                          /* round 176: the sun (its own panel) */
 {{246,196,74,255,244,196,0},{0,0,0,0,0,0,0},{0,0,0,0,0,0,0}},                          /* round 214: Beerus (his collar) */
 {{150,16,44,255,150,96,5},{120,16,70,255,120,130,5},{0,0,0,0,0,0,0}},                   /* round 214: the echo of the God */
};
static float mh_mech_bar(ImDrawList *d,const FpActor &a,float cx,float y,float k,float t,bool effects,int actor,bool es){
 static float tr[FP_ACTORS];int ai=actor>=0&&actor<FP_ACTORS?actor:0;int kd=a.mechKind>=1&&a.mechKind<=14?a.mechKind:0;if(!kd)return 0;
 if(kd==5)return mh_limiter_panel(d,a,cx,y,k,t,effects,ai,es); /* round 159 */
 if(kd==11)return mh_adapt_panel(d,a,cx,y,k,t,effects,ai,es); /* round 149: a panel of his own */
 if(kd==12)return mh_sun_panel(d,a,cx,y,k,t,effects,ai,es); /* round 176 */
 if(kd==13)return mh_beerus_panel(d,a,cx,y,k,t,effects,ai,es); /* round 214 */
 int st=a.mechStyle<0?-1:a.mechStyle>2?0:a.mechStyle;MhMechLook L=st<0?MhMechLook{235,150,0,255,215,90,0}:kMhMech[kd][st];if(kd==8&&st>=0)L=kMhGohan[a.mechStyle<6?a.mechStyle:0];if(!L.r1&&!L.g1)L=kMhMech[kd][0];
 HudR129 fr=mh_frame(a);const float under=fr.host==1?4.4f*k:0;int gPhase=kd==8?a.mechAux&15:0,gLeft=kd==8?a.mechAux>>4:0; /* round 129 */
 int laps=0;float f;
 if(a.mechMax>0)f=mh_clamp((float)a.mechVal/a.mechMax);else{laps=a.mechVal/100;f=(a.mechVal%100)/100.f;if(laps>0&&f<.01f){f=1;laps--;}}
 if(kd==6)f=mh_clamp(a.mechAux/1000.f); /* Shaggy: his own 0..1000 */
 if(kd==8)f=mh_clamp(a.mechVal/1000.f);
 bool full=(f>=.999f&&a.mechMax>0)||gPhase==1;float pulse=.75f+.25f*sinf(t*(full?10:5));
 ImU32 c0=IM_COL32(L.r0,L.g0,L.b0,240),c1=IM_COL32(L.r1,L.g1,L.b1,245);
 if(laps>0){int g=laps>4?4:laps;c0=IM_COL32(L.r0+(255-L.r0)*g/10,L.g0+(255-L.g0)*g/10,L.b0+(255-L.b0)*g/10,245);}
 {static const signed char sh[15]={0,MH_CONCAVE,MH_EYE,MH_JAGGED,MH_SPIKED,0,MH_PLAIN,MH_ARMOUR,MH_ARROW,MH_SCYTHE,MH_CAPSULE,0,0,0,MH_CAPSULE},ic[15]={-1,MI_VORTEX,MI_EYE,MI_CLAWS,MI_HAKAI,-1,-1,MI_SHIELD,MI_STAR,MI_SCYTHE,MI_CORE,-1,-1,-1,MI_STAR}; /* round 160: a silhouette and an icon each */
  MhBarLook B;B.shape=sh[kd];B.icon=ic[kd];B.edge=IM_COL32((L.r1+230)/2,(L.g1+216)/2,(L.b1+190)/2,245);B.actor=ai;B.effects=effects;B.slot=0;
  B.key=kd==14?a.mechAux:kd==1?a.mechVal/150:kd==2||kd==3?a.mechVal/100:kd==4?a.mechVal/50:kd==6?a.mechVal:kd==7?(a.mechStyle==1?0:1):kd==8?(gPhase==1?2:gPhase==2?0:1):kd==9?a.mechVal/50:a.mechPct/25;
  mh_state_bar(d,cx,y+10*k,k,f,c0,full?IM_COL32(255,255,255,255):c1,&tr[ai],kd==10&&a.mechStyle==1,t,1.f,B);
  if(kd==2){const ImVec2 e(cx,y+8.f*k);d->AddEllipseFilled(e,ImVec2(3.7f*k,1.9f*k),a.mechAux?IM_COL32(255,240,170,255):IM_COL32(120,96,120,255),0,18);d->AddCircleFilled(e,(a.mechAux?1.4f:.8f)*k,IM_COL32(40,8,30,255),10);} /* the eye on the frame: open once it is his */
  if(kd==7&&a.mechStyle==1)for(int j=0;j<3;j++){const float x=cx+(j-1)*17*k;d->AddLine(ImVec2(x-2*k,y+9*k),ImVec2(x+.6f*k,y+12*k),IM_COL32(20,14,28,255),1.2f*k);d->AddLine(ImVec2(x+.6f*k,y+12*k),ImVec2(x-1*k,y+15.4f*k),IM_COL32(20,14,28,255),1.2f*k);}}
 if(effects&&f>0)mh_bar_fx(d,L.fx,ImVec2(cx-29*k,y+10*k),cx-29*k+58*k*f,4.2f*k,k,t,ai,IM_COL32(L.r1,L.g1,L.b1,255),1.f);
 for(int j=0;j<laps&&j<10;j++){float x=cx-29*k+j*4*k;const float qx=x+1.5f*k,qy=y+17.1f*k+under;d->AddQuadFilled(ImVec2(qx-1.7f*k,qy),ImVec2(qx,qy-1.7f*k),ImVec2(qx+1.7f*k,qy),ImVec2(qx,qy+1.7f*k),IM_COL32(L.r1,L.g1,L.b1,(int)(255*pulse)));} /* a pip per lap */
 for(int j=0;j<3&&kd==8;j++){const float qx=cx+(j-1)*6*k,qy=y+17.3f*k+under;d->AddQuadFilled(ImVec2(qx-1.8f*k,qy),ImVec2(qx,qy-1.8f*k),ImVec2(qx+1.8f*k,qy),ImVec2(qx,qy+1.8f*k),j<gLeft?IM_COL32(L.r1,L.g1,L.b1,245):IM_COL32(60,55,60,200));} /* the bursts he has left */
 if(fr.host==1)mh_wear_line(d,a,cx,y+16.7f*k,k,t);
 char s[96];const char *nm;
 switch(kd){
  case 1:nm=es?"ABSORCIÓN":"ABSORPTION";snprintf(s,sizeof(s),"%s %d/%d  +%d%%",nm,a.mechVal,a.mechMax,a.mechPct);break;
  case 2:nm=a.mechAux?(es?"ADAPTACIÓN · OJO":"ADAPTATION · EYE"):(es?"ADAPTACIÓN":"ADAPTATION");snprintf(s,sizeof(s),"%s %d  +%d%%",nm,a.mechVal,a.mechPct);break;
  case 3:nm=a.mechAux==2?(es?"FURIA LEGENDARIA":"LEGENDARY FURY"):(es?"FURIA":"FURY");snprintf(s,sizeof(s),"%s %d  +%d%%",nm,a.mechVal,a.mechPct);break;
  case 4:snprintf(s,sizeof(s),es?"EGO %d/%d  +%d%%":"EGO %d/%d  +%d%%",a.mechVal,a.mechMax,a.mechPct);break;
  case 7:if(a.mechStyle==1)snprintf(s,sizeof(s),"%s",es?"RUEDA ROTA":"WHEEL CRACKED");else snprintf(s,sizeof(s),es?"ADAPTACIÓN  ·  RESISTE %d%%":"ADAPTATION  ·  SHRUGS %d%%",a.mechPct);break; /* round 124: Hildegarn */
  case 8:{static const char *const n0[3][2]={{"RAGE","IRA"},{"POTENTIAL","POTENCIAL"},{"BEAST","BESTIA"}},*const n1[3][2]={{"RAGE UNLEASHED!","¡IRA DESATADA!"},{"POTENTIAL UNLEASHED!","¡POTENCIAL LIBERADO!"},{"BEAST UNLEASHED!","¡BESTIA DESATADA!"}};int g=a.mechStyle==4?1:a.mechStyle==5?2:0;
   if(gPhase==1)snprintf(s,sizeof(s),"%s  +%d%%",n1[g][es],a.mechPct);else if(gPhase==2)snprintf(s,sizeof(s),es?"%s · RECUPERANDO":"%s · RECOVERING",n0[g][es]);
   else if(a.mechPct>0)snprintf(s,sizeof(s),"%s %d%%  +%d%%",n0[g][es],a.mechVal/10,a.mechPct);else snprintf(s,sizeof(s),"%s %d%%",n0[g][es],a.mechVal/10);break;} /* round 129: Gohan */
  case 9:if(a.mechMax>0)snprintf(s,sizeof(s),"ZENKAI %d/%d  +%d%%",a.mechVal,a.mechMax,a.mechPct);else snprintf(s,sizeof(s),"ZENKAI %d  +%d%%",a.mechVal,a.mechPct);break; /* round 129: Goku Black */
  case 14:if(a.mechAux==2)snprintf(s,sizeof(s),"%s",es?"¡KI DIVINO ASIMILADO!":"DIVINE KI TAKEN IN!");else if(a.mechAux)snprintf(s,sizeof(s),"%s",es?"ECO DEL DIOS":"ECHO OF THE GOD");else snprintf(s,sizeof(s),es?"ASIMILANDO KI DIVINO  %d%%":"TAKING IN DIVINE KI  %d%%",a.mechVal/10);break; /* round 214 */
  case 10:snprintf(s,sizeof(s),es?"KEBIA EVOLUCIONA  +%d%%  ·  NÚCLEO %ds":"KEBIA EVOLVES  +%d%%  ·  CORE %ds",a.mechPct,a.mechAux);break; /* round 148 */
  default:{static const char *const ph[5]={"1%","3%","10%","50%","100%"};int p=a.mechVal>=0&&a.mechVal<5?a.mechVal:0;snprintf(s,sizeof(s),es?"SHAGGY AL %s  ·  %d%% DEL RIVAL":"SHAGGY AT %s  ·  %d%% OF RIVAL",ph[p],a.mechPct);}
 }
 if(fr.host==1&&fr.text!=HUD_R129_OWN)mh_text(d,ImVec2(cx,y+1*k),6.6f*k,fr.text==HUD_R129_WEAR_CRIT?IM_COL32(255,(int)(110*pulse),(int)(110*pulse),255):IM_COL32(255,165,80,245),mh_wear_text(fr.text,es),true,150*k);
 else mh_text(d,ImVec2(cx,y+1*k),6.4f*k,IM_COL32((int)(L.r1*pulse+255*(1-pulse)),(int)(L.g1*pulse+255*(1-pulse)),(int)(L.b1*pulse+255*(1-pulse)),250),s,true,170*k);
 mh_mech_bar_wheel_hook(d,a,cx,y,k,t,effects,actor); /* round 124 */
 return 22*k;
}
/* What a fighter has going on besides its gauges (fusion offer, assist, revival, Kaioken, time, wear, mechanics), over a
   head of radius r at c; `infoY`: where the assist is written. (Round 169: apart, for the Modern HUD too.) */
static void mh_status(ImDrawList *d,const FpActor &a,ImVec2 c,float r,float k,float infoY,float t,bool effects,int actor){
 if(a.fusionAccept){
  ImVec2 button(c.x,c.y-r-21*k);d->AddCircleFilled(button,8*k,IM_COL32(12,22,38,220),20);d->AddCircle(button,8*k,IM_COL32(255,218,120,245),20,1.2f*k);
  mh_text(d,ImVec2(button.x,button.y-3*k),6*k,IM_COL32(255,240,195,255),"R3",true);
  mh_text(d,ImVec2(button.x,button.y-18*k),7*k,IM_COL32(255,224,145,245),sMhConfig.es?"Aceptar fusión":"Accept fusion",true,110*k);
 }
 if(a.assistKind&&(a.assistState||a.assistHelpers||a.assistMove[0])){
  bool es=sMhConfig.es;char msg[96];const char*kind=a.assistKind==1?(es?"Rayo":"Beam"):a.assistKind==2?(es?"Acometida":"Rush"):a.assistMove[0]?a.assistMove:(es?"Definitivo":"Ultimate");
  if(a.assistState==1)snprintf(msg,sizeof(msg),es?"R3: ayudar (%s)":"R3: assist (%s)",kind);
  else if(a.assistState==4)snprintf(msg,sizeof(msg),"%s",es?"R3: pedir ayuda":"R3: call a partner");
  else if(a.assistState)snprintf(msg,sizeof(msg),es?"%s: %s":"%s: %s",kind,a.assistState==2?(es?"uniéndose":"joining"):(es?"asistiendo":"assisting"));
  else if(!a.assistHelpers)snprintf(msg,sizeof(msg),es?"Definitivo: %s":"Ultimate: %s",kind);
  else snprintf(msg,sizeof(msg),es?"%s +%d aliados":"%s +%d helpers",kind,a.assistHelpers);
  mh_text(d,ImVec2(c.x,infoY),9*k,IM_COL32(255,221,135,245),msg,true,145*k);
 }
 if(a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering){
  bool es=sMhConfig.es;
  const char *hint=a.reviveRecovering?(es?"Recuperándose":"Recovering"):a.reviveInsufficient?(es?"Faltan reservas":"Need stocks"):(es?"Reanimando":"Reviving");
  mh_text(d,ImVec2(c.x,c.y-r-28*k),7*k,IM_COL32(124,255,192,255),hint,true,100*k);
  if(!a.reviveRecovering){ImVec2 lo(c.x-22*k,c.y-r-19*k);mh_mini_bar(d,lo,ImVec2(lo.x+44*k,lo.y+2.6f*k),a.reviveProgress/1000.f,IM_COL32(124,255,192,245),k,t);}
 }
 if(a.kaioken>1){ /* round 45: the Kaioken step over the head, red, and its strain bar (orange, white when nearly full) */
  bool rv=a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering;float y=c.y-r-(rv?44:28)*k;char kk[32];
  bool blueK=a.wearStyle==13||a.wearStyle==5; /* round 119: on a Blue form, the Blue Kaioken colours */
  {const char *kn=a.kaiokenAndroid==2?(sMhConfig.es?"IMPULSO KEBIA":"KEBIA BOOST"):a.kaiokenAndroid?"POTENCIA":"KAIOKEN"; /* round 61: Android Yamcha's Potencia Maxima */
  if(a.kaiokenTop>=a.kaioken&&a.kaiokenTop>1)snprintf(kk,sizeof(kk),"%s x%d / x%d",kn,a.kaioken,a.kaiokenTop); /* round 49: the step and the fighter's top */
  else snprintf(kk,sizeof(kk),"%s x%d",kn,a.kaioken);}
  float pulse=a.kaioken>=10?.75f+.25f*sinf(t*10):1.f;
  {int g=a.kaioken>=100?255:a.kaioken>=40?150:70; /* round 49: white-hot from x100, brighter from x40 */
   const HudR129 fr=mh_frame(a);/* round 129: one frame */
   if(fr.host==2)mh_wear_line(d,a,c.x,y+15.7f*k,k,t);
   if(fr.host==2&&fr.text!=HUD_R129_OWN)mh_text(d,ImVec2(c.x,y),6.8f*k,fr.text==HUD_R129_WEAR_CRIT?IM_COL32(255,90,90,255):IM_COL32(255,165,80,245),mh_wear_text(fr.text,sMhConfig.es),true,130*k);
   else mh_text(d,ImVec2(c.x,y),(a.kaioken>=40?9.f:a.kaioken>=10?8.f:7.f)*k,a.kaiokenAndroid==2?IM_COL32((int)(120*pulse)+90,255,(int)(150*pulse)+50,255):IM_COL32(255,(int)(g*pulse),(int)((g-10)*pulse),255),kk,true,130*k);}
  if(a.kaiokenSore>0){bool es=sMhConfig.es;mh_text(d,ImVec2(c.x,y+(mh_frame(a).host==2?23.f:20.f)*k),6*k,IM_COL32(255,170,120,235),es?"Cuerpo resentido":"Body sore",true,110*k);} /* round 49: the consequence of coming down (round 119: under the step marks) */
  { /* round 119: the strain as a state bar (the wear bar's frame), Kaioken red (Blue Kaioken blue to red), heat rising
       off it, white-hot and pulsing from 85 %, and a mark per step reached on the way to the fighter's top */
   static float trK[FP_ACTORS];int ai=actor>=0&&actor<FP_ACTORS?actor:0;float f=mh_clamp(a.kaiokenTension/1000.f);
   const MhWearLook &L=kMhWear[a.kaiokenAndroid==2?21:blueK?13:8];bool hot=f>.85f;float hp=.5f+.5f*sinf(t*12);
   ImU32 c0=IM_COL32(L.r0,L.g0,L.b0,245),c1=hot?IM_COL32(255,(int)(200+55*hp),(int)(170+70*hp),255):IM_COL32(L.r1,L.g1,L.b1,245);
   MhBarLook B;B.shape=MH_STEPS;B.icon=a.kaiokenAndroid==2?MI_CORE:a.kaiokenAndroid?MI_BOLT:MI_FLAME;B.edge=a.kaiokenAndroid==1?IM_COL32(255,214,110,245):IM_COL32((L.r1+230)/2,(L.g1+200)/2,(L.b1+170)/2,245);B.key=a.kaioken;B.slot=1;B.actor=ai;B.effects=effects;
   mh_state_bar(d,c.x,y+9*k,k,f,c0,c1,&trK[ai],hot,t,1.f,B);
   if(effects&&f>0)mh_bar_fx(d,5,ImVec2(c.x-29*k,y+9*k),c.x-29*k+58*k*f,4.2f*k,k,t,ai,IM_COL32(255,150,90,255),1.f);
   {static const int st[6]={2,10,20,50,100,200};int top=a.kaiokenTop>1?a.kaiokenTop:a.kaioken,n=0;for(int j=0;j<6;j++)if(st[j]<=top)n++;
    for(int j=0;j<n;j++){float x=c.x-(n-1)*3.5f*k+j*7*k;bool on=a.kaioken>=st[j];const float q=(on?1.9f:1.3f)*k,qy=y+(mh_frame(a).host==2?20.6f:17.f)*k;d->AddTriangleFilled(ImVec2(x-q,qy+q*.7f),ImVec2(x+q,qy+q*.7f),ImVec2(x,qy-q),on?IM_COL32(255,(int)(120+100*(j==n-1?hp:0)),80,250):IM_COL32(110,40,40,210));}}}
 }
 else if(a.kaiokenLock>0&&a.kaiokenTop>0){ /* round 49: out of x100 / x200 the Kaioken is locked: say for how long */
  bool es=sMhConfig.es;bool rv=a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering;char kk[48];
  snprintf(kk,sizeof(kk),es?"Kaioken bloqueado %ds":"Kaioken locked %ds",(a.kaiokenLock+29)/30);
  mh_text(d,ImVec2(c.x,c.y-r-(rv?44:28)*k),6.5f*k,IM_COL32(200,120,110,230),kk,true,120*k);
 }
 if(a.speedKind||a.wearBar>=0){ /* round 113: Hit's time, Dyspo's light speed, the slowed rival (over the head) and the form wear bar */
  bool es=sMhConfig.es;bool rv=a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering;bool kk=a.kaioken>1||(a.kaiokenLock>0&&a.kaiokenTop>0);
  float y=c.y-r-((rv?44:28)+(kk?20:0))*k;char sb[64];
  if(a.speedKind==1||a.speedKind==2||a.speedKind==3){ImU32 col,bc;float f=mh_clamp(a.speedBar/1000.f),pulse=.8f+.2f*sinf(t*(a.speedLv>=3?12:7));
   if(a.speedKind==1){if(a.speedPp>0)snprintf(sb,sizeof(sb),es?"SALTO TEMPORAL %d/%d  PROGRESO PURO +%d":"TIME SKIP %d/%d  PURE PROGRESS +%d",a.speedLv,a.speedLvMax,a.speedPp);
    else snprintf(sb,sizeof(sb),es?"SALTO TEMPORAL %d/%d":"TIME SKIP %d/%d",a.speedLv,a.speedLvMax);col=IM_COL32((int)(200*pulse),(int)(120*pulse),255,255);bc=IM_COL32(170,90,255,240);}
   else if(a.speedKind==2){snprintf(sb,sizeof(sb),"%s",es?"TIEMPO RALENTIZADO":"TIME SLOWED");col=IM_COL32(130,150,255,250);bc=IM_COL32(110,130,255,235);}
   else{snprintf(sb,sizeof(sb),es?"VELOCIDAD DE LA LUZ %d/%d":"LIGHT SPEED %d/%d",a.speedLv,a.speedLvMax);col=a.speedLv>=3?IM_COL32(110,(int)(235*pulse),255,255):IM_COL32(235,(int)(100*pulse),255,255);bc=a.speedLv>=3?IM_COL32(90,230,255,240):IM_COL32(225,80,255,240);}
   mh_text(d,ImVec2(c.x,y),(a.speedLv>=3?8.5f:7.5f)*k,col,sb,true,170*k);
   {static float trS[FP_ACTORS];int ai=actor>=0&&actor<FP_ACTORS?actor:0;ImU32 c0=(bc&0x00FFFFFFu)|0xF0000000u,c1=IM_COL32(255,240,255,245);
    MhBarLook B;B.shape=MH_CLOCK;B.icon=a.speedKind==3?MI_BOLT:MI_CLOCK;B.edge=(bc&0x00FFFFFFu)|0xF5000000u;B.key=a.speedLv;B.slot=2;B.actor=ai;B.effects=effects;
    mh_state_bar(d,c.x,y+9*k,k,f,c0,f<.15f?IM_COL32(255,250,255,255):c1,&trS[ai],f<.15f,t,1.f,B);}
   if(a.speedKind==1&&a.speedBlind)mh_text(d,ImVec2(c.x,y+13*k),6*k,IM_COL32(235,205,255,240),es?"El rival no le ve":"The rival cannot see him",true,120*k);
   else if(a.speedKind==3&&f<.12f&&fmodf(t,.4f)<.2f)mh_text(d,ImVec2(c.x,y+13*k),6*k,IM_COL32(255,200,255,240),es?"KI BAJO":"LOW KI",true,90*k);
   y-=12*k;}
  else if(a.speedKind==4||a.speedKind==5){snprintf(sb,sizeof(sb),a.speedKind==4?(es?"Tiempo listo en %ds":"Time ready in %ds"):(es?"Velocidad lista en %ds":"Speed ready in %ds"),a.speedCd);
   mh_text(d,ImVec2(c.x,y),6*k,IM_COL32(190,160,230,220),sb,true,130*k);y-=10*k;}
  if(a.wearBar>=0&&!mh_frame(a).host){ /* round 114: amber -> orange -> red, softer while the form is fresh, a trail of what was just lost */
   static float trW[FP_ACTORS];int ai=actor>=0&&actor<FP_ACTORS?actor:0;float f=mh_clamp(a.wearBar/1000.f),al=f>.6f?.62f:1.f;bool blink=a.wearWarn==2&&fmodf(t,.44f)<.22f;
   ImU32 c0,c1;const MhWearLook &L=kMhWear[a.wearStyle>=0&&a.wearStyle<27?a.wearStyle:0]; /* round 115: the form's own colours */
   if(a.wearWarn==2){c0=IM_COL32(170,10,25,blink?150:255);c1=IM_COL32((L.r1+255*2)/3,(L.g1+60*2)/3,(L.b1+60*2)/3,blink?150:255);} /* critical: red, a hint of the form */
   else{int A0=(int)(240*al);float m=a.wearWarn==1?.45f:f<.5f?.18f:0.f; /* at the limit and under half: towards orange */
    c0=IM_COL32((int)(L.r0+(220-L.r0)*m),(int)(L.g0+(80-L.g0)*m),(int)(L.b0+(10-L.b0)*m),A0);
    c1=IM_COL32((int)(L.r1+(255-L.r1)*m),(int)(L.g1+(160-L.g1)*m),(int)(L.b1+(60-L.b1)*m),A0);}
   MhBarLook B;B.icon=MI_HOUR;B.edge=IM_COL32((L.r1+230)/2,(L.g1+216)/2,(L.b1+190)/2,(int)(240*al));B.actor=ai;B.effects=effects;
   mh_state_bar(d,c.x,y+10*k,k,f,c0,c1,&trW[ai],a.wearWarn==2,t,al,B);
   if(effects&&a.wearWarn<2&&f>0)mh_bar_fx(d,L.fx,ImVec2(c.x-29*k,y+10*k),c.x-29*k+58*k*f,4.2f*k,k,t,ai,IM_COL32(L.r1,L.g1,L.b1,255),al);
   if(a.wearWarn){float p=a.wearWarn==2?(.55f+.45f*sinf(t*9)):1.f;
    mh_text(d,ImVec2(c.x,y+1*k),(a.wearWarn==2?6.6f:6.f)*k,a.wearWarn==2?IM_COL32(255,(int)(90*p),(int)(90*p),255):IM_COL32(255,165,80,245),
     a.wearWarn==2?(es?"¡FORMA AL LÍMITE!":"FORM GIVING WAY!"):(es?"FORMA AL LÍMITE":"FORM AT ITS LIMIT"),true,130*k);}}
 }
 if(a.restKind&&a.wearBar<0&&!a.speedKind){ /* round 170: the stronger form rests: how much it has, or that it is ready */
  const bool es=sMhConfig.es,rv=a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering,kk=a.kaioken>1||(a.kaiokenLock>0&&a.kaiokenTop>0),fast=a.restKind==4;char rb[48]; /* 4, round 172: charging ki rests it faster */
  const float y=c.y-r-((rv?44:28)+(kk?20:0)+(a.mechKind?20:0))*k,W=46*k,x=c.x-W*.5f,f=mh_clamp(a.restVal/1000.f);
  if(a.restKind==3){const float p=.75f+.25f*sinf(t*8);mh_text(d,ImVec2(c.x,y+4*k),6.6f*k,IM_COL32((int)(120*p),255,(int)(160*p),250),es?"¡Forma descansada!":"Form rested!",true,120*k);}
  else{if(a.restKind==2)snprintf(rb,sizeof(rb),es?"Forma bloqueada %ds":"Form locked %ds",a.restVal);else snprintf(rb,sizeof(rb),fast?(es?"Descanso con ki %d%%":"Resting with ki %d%%"):(es?"Forma descansando %d%%":"Form resting %d%%"),a.restVal/10);
   mh_text(d,ImVec2(c.x,y+3*k),5.6f*k,a.restKind==2?IM_COL32(215,140,130,225):fast?IM_COL32(150,255,235,250):IM_COL32(170,205,235,225),rb,true,120*k);
   if(a.restKind!=2){const float gl=fast?.5f+.5f*sinf(t*10):0;if(fast)d->AddRectFilled(ImVec2(x-2.5f*k,y+8.7f*k),ImVec2(x+W+2.5f*k,y+14.9f*k),IM_COL32(90,255,225,(int)(40+70*gl)),2.5f*k);d->AddRectFilled(ImVec2(x-.8f*k,y+10.2f*k),ImVec2(x+W+.8f*k,y+13.4f*k),IM_COL32(8,6,12,200),1.6f*k);d->AddRectFilled(ImVec2(x,y+11*k),ImVec2(x+W*f,y+12.6f*k),fast?IM_COL32(120,255,225,255):IM_COL32(110,180,235,235),1.f*k);}}
 }
 if(a.mechKind){ /* round 119: the mechanic's bar, above the Kaioken / speed / wear bars */
  bool rv=a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering;bool kk=a.kaioken>1||(a.kaiokenLock>0&&a.kaiokenTop>0);
  float y=c.y-r-((rv?44:28)+(kk?20:0)+(a.wearBar>=0?(mh_frame(a).host?4:20):0)+(a.speedKind?14:0)+12)*k;
  mh_mech_bar(d,a,c.x,y,k,t,effects,actor,sMhConfig.es);}
}
static void mh_gauge(ImDrawList *d,const FpActor &a,ImVec2 c,float r,bool hex,bool layered,float t,bool effects,bool label,int actor){
 float hp=layered?(a.hp>0?(float)((a.hp-1)%10000+1)/10000:0):a.hpMax>0?(float)a.hp/a.hpMax:0;
 int layers=a.hp>0?(a.hp-1)/10000:0;float ki=a.kiMax>0?(float)a.ki/a.kiMax:0;
 const HtState &trail=sMhTrail[actor];float trailHi=layered?mh_clamp((trail.high*a.hpMax-layers*10000.f)/10000.f):trail.high,trailLo=layered?mh_clamp((trail.low*a.hpMax-layers*10000.f)/10000.f):trail.low;float maxKi=mh_clamp(a.maxPower/30000.f);
 float k=r/17;const float pi=3.14159265f;
 d->AddCircleFilled(ImVec2(c.x+1*k,c.y+2*k),r+3*k,IM_COL32(0,4,14,(int)(105*sMhConfig.background)),48);
 d->AddCircleFilled(c,r-2*k,IM_COL32(18,31,46,(int)(115*sMhConfig.background)),48);
 bool stockFace=false;
 if(SDL_GPUTexture *tex=sMhConfig.portraits?mh_portrait(a.chara,a.costume,&stockFace):nullptr)d->AddImageRounded(ImTextureRef((ImTextureID)(intptr_t)tex),ImVec2(c.x-r+5*k,c.y-r+5*k),ImVec2(c.x+r-5*k,c.y+r-5*k),stockFace?ImVec2(8.f/64,3.f/64):ImVec2(0,0),stockFace?ImVec2(45.f/64,40.f/64):ImVec2(1,1),IM_COL32_WHITE,(r-5*k)*.75f);
 if(!hex){
  // Original previous-port shader: layered = opposing health/Ki semicircles;
  // non-layered = two 270-degree tracks with the characteristic bottom gap.
  float start=layered?pi:pi*.75f,span=layered?pi:pi*1.5f;
  ImU32 hpColor=layered?mh_health(layers):(hp<.3f?IM_COL32(245,41,31,242):IM_COL32(51,232,97,242));
  mh_arc(d,c,r,start,start+span,layered&&layers?mh_health(layers-1,115):IM_COL32(145,171,189,115),2.6f*k);
  mh_arc(d,c,r,start,start+span*mh_clamp(hp),hpColor,2.6f*k);
  if(trailHi>hp)mh_arc(d,c,r,start+span*hp,start+span*trailHi,IM_COL32(255,65,55,245),3*k);
  if(trailLo<hp)mh_arc(d,c,r,start+span*trailLo,start+span*hp,IM_COL32(115,255,150,250),3*k);
  int segments=layered?5:1;float kr=layered?r:r-3.8f*k;
  for(int i=0;i<segments;i++){float lo=(float)i/segments,hi=(float)(i+1)/segments,part=mh_clamp(ki*segments-i);
   float ka=layered?pi*(1-hi):start+lo*span,kb=layered?pi*(1-lo):start+hi*span;
   float gap=layered?.025f:0;mh_arc(d,c,kr,ka+gap,kb-gap,IM_COL32(145,171,189,115),2.6f*k);
   if(layered)mh_arc(d,c,kr,kb-gap-(kb-ka-2*gap)*part,kb-gap,IM_COL32(255,211,65,242),2.6f*k);
   else mh_arc(d,c,kr,ka,ka+(kb-ka)*part,IM_COL32(255,211,65,242),2.6f*k);
   float mp=mh_clamp(maxKi*segments-i);if(layered)mh_arc(d,c,kr,kb-gap-(kb-ka-2*gap)*mp,kb-gap,IM_COL32(45,160,255,255),3*k);else mh_arc(d,c,kr,ka,ka+(kb-ka)*mp,IM_COL32(45,160,255,255),3*k);
  }
 }else{
  ImVec2 up[4]={ImVec2(c.x-r,c.y),ImVec2(c.x-r*.5f,c.y-r*.866f),ImVec2(c.x+r*.5f,c.y-r*.866f),ImVec2(c.x+r,c.y)};
  ImVec2 down[4]={up[0],ImVec2(c.x-r*.5f,c.y+r*.866f),ImVec2(c.x+r*.5f,c.y+r*.866f),up[3]};
  mh_line_track(d,up,4,0,1,IM_COL32(18,34,48,230),4*k);mh_line_track(d,down,4,0,1,IM_COL32(18,34,48,230),4*k);
  if(layered&&layers>0)mh_line_track(d,up,4,0,1,mh_health(layers-1,75),3*k);
  mh_line_track(d,up,4,0,mh_clamp(hp),mh_health(layers),2.6f*k);
  if(trailHi>hp)mh_line_track(d,up,4,hp,trailHi,IM_COL32(255,65,55,245),3*k);
  if(trailLo<hp)mh_line_track(d,up,4,trailLo,hp,IM_COL32(115,255,150,250),3*k);
  int segments=layered?5:1;for(int i=0;i<segments;i++){float lo=(float)i/segments+.008f,hi=(float)(i+1)/segments-.008f;mh_line_track(d,down,4,lo,lo+(hi-lo)*mh_clamp(ki*segments-i),IM_COL32(255,211,65,235),2.5f*k);mh_line_track(d,down,4,lo,lo+(hi-lo)*mh_clamp(maxKi*segments-i),IM_COL32(45,160,255,255),3*k);}
 }
 if(!hex){ /* round 160: a fine metal rim and a bright tip on the health */
  mh_arc(d,c,r+2.1f*k,layered?pi:pi*.75f,layered?2*pi:pi*2.25f,IM_COL32(236,222,186,120),.6f*k);mh_arc(d,c,r-2.f*k,layered?pi:pi*.75f,layered?2*pi:pi*2.25f,IM_COL32(0,0,0,110),.6f*k);
  if(hp>.01f){const float q=layered?pi+pi*mh_clamp(hp):pi*.75f+pi*1.5f*mh_clamp(hp);d->AddCircleFilled(ImVec2(c.x+cosf(q)*r,c.y+sinf(q)*r),1.7f*k,IM_COL32(255,255,255,235),10);}
  if(maxKi>=.999f)mh_arc(d,c,r+3.6f*k,t*1.8f,t*1.8f+pi*.7f,IM_COL32(255,216,74,200),.9f*k);}
 // Prior HUD stock ticks, including one partially filled next stock; no new long bar.
 int stocks=a.blast/100000,limit=a.blastMax/100000;float charge=stocks<limit?(a.blast%100000)/100000.f:0;int slots=stocks+(stocks<limit);float step=4*k,left=c.x-slots*step*.5f;
 for(int i=0;i<slots;i++){ImVec2 lo(left+i*step,c.y+r+4*k),hi(lo.x+step-k,lo.y+2*k);d->AddRectFilled(lo,hi,IM_COL32(19,35,50,160));float amount=i<stocks?1:charge;if(amount>0)d->AddRectFilled(lo,ImVec2(lo.x+(hi.x-lo.x)*amount,hi.y),IM_COL32(242,199,80,242));}
 char str[80];float infoY=c.y+r+(a.fusionSeconds>0&&sMhConfig.timer?35:27)*k;
 if(layered){snprintf(str,sizeof(str),"%d",a.hp>0?layers+1:0);mh_text(d,ImVec2(c.x,c.y-r-8*k),7*k,IM_COL32(237,249,255,255),str,true);}
 if(label){if(a.player>0)snprintf(str,sizeof(str),"P%d",a.player);else snprintf(str,sizeof(str),"COM");mh_text(d,ImVec2(c.x,c.y+r+(a.fusionSeconds>0&&sMhConfig.timer?17:8)*k),6*k,IM_COL32(221,238,250,240),str,true);}
 if(a.fusionMove>=0&&sMhConfig.owner){if(a.fusionMove!=a.fusionAttack)snprintf(str,sizeof(str),sMhConfig.es?"Mover P%d / Atacar P%d":"Move P%d / Attack P%d",a.fusionMove+1,a.fusionAttack+1);else snprintf(str,sizeof(str),"P%d",a.fusionAttack+1);mh_text(d,ImVec2(c.x,infoY),6*k,IM_COL32(101,218,255,255),str,true,80*k);infoY+=9*k;
 if(sMhConfig.countdown&&sMhConfig.controls!=4&&sMhConfig.controls!=5){snprintf(str,sizeof(str),"%ds",a.fusionSwap);mh_text(d,ImVec2(c.x,infoY),6*k,IM_COL32(255,213,104,255),str,true);infoY+=9*k;}}
 if(a.fusionSeconds>0&&sMhConfig.timer){
  float remaining=mh_clamp(a.fusionProgress/1000.f),outer=r+12*k;const int pieces=24;
  for(int j=0;j<pieces;j++){float lo=j/(float)pieces,hi=(j+1.f)/pieces,part=mh_clamp((remaining-lo)*pieces);ImU32 color=remaining<.2f?IM_COL32(255,102,70,245):IM_COL32(255,215,105,235);
   if(!hex){float start=-pi*.5f+lo*2*pi,end=-pi*.5f+hi*2*pi;mh_arc(d,c,outer,start+.025f,end-.025f,IM_COL32(120,140,160,70),2*k);if(part>0)mh_arc(d,c,outer,start+.025f,start+.025f+(end-start-.05f)*part,color,2*k);}
   else {ImVec2 track[7];for(int v=0;v<7;v++){float angle=pi/3*v;track[v]=ImVec2(c.x+cosf(angle)*outer,c.y+sinf(angle)*outer);}mh_line_track(d,track,7,lo+.003f,hi-.003f,IM_COL32(120,140,160,70),2*k);if(part>0)mh_line_track(d,track,7,lo+.003f,lo+.003f+(hi-lo-.006f)*part,color,2*k);}
  }
 }
 mh_status(d,a,c,r,k,infoY,t,effects,actor);
 if(effects&&a.poweredUp){
  static SDL_GPUTexture *bolts;static bool tried;if(!tried){tried=true;bolts=mod_parity_art("sparking-lightning-v2");}
  float pulse=.5f+.5f*sinf(t*8);mh_arc(d,c,r+2*k,-pi*.5f,pi*1.5f,IM_COL32(255,216,80,(int)(45+55*pulse)),4*k);
  if(bolts)for(int j=0;j<2;j++){int frame=((int)(t*12)+a.chara+j*2)&3;float u=(frame&1)*.5f,v=(frame>>1)*.5f,angle=j?-.38f:2.76f,sz=r*1.04f;ImVec2 pos(c.x+cosf(angle)*r*1.1f-sz*.5f,c.y+sinf(angle)*r*1.1f-sz*.5f);d->AddImage(ImTextureRef((ImTextureID)(intptr_t)bolts),pos,ImVec2(pos.x+sz,pos.y+sz),ImVec2(j?u+.5f:u,v),ImVec2(j?u:u+.5f,v+.5f),IM_COL32(255,255,255,240));}

 }
}
// The defuse cinematic's crack: lightning down the front of the body, three glow layers as in tools/defuse-previewer.
static bool mh_defuse_any(const FpState &st){for(int i=0;i<FP_CRACKS;i++)if(st.defuse[i].active)return true;return false;}
static void mh_defuse_lights(ImDrawList *d,const FpState &st,float sx,float sy){
 for(int q=0;q<st.viewCount;q++){
  const FpView &v=st.view[q];ImVec2 lo(gUiPresentX+v.x*sx,gUiPresentY+v.y*sy),hi(lo.x+v.w*sx,lo.y+v.h*sy);d->PushClipRect(lo,hi,true);
  for(int i=0;i<FP_CRACKS;i++){
   const FpDefuseLight &l=st.defuse[i];if(!l.active||q>=FP_VIEWS)continue;
   static const struct {float width,alpha;int r,g,b;} layer[3]={{4.f,.18f,255,219,115},{1.8f,.5f,255,242,191},{.6f,1.f,255,255,255}};
   for(int k=0;k<3;k++)for(int j=0;j<l.count[q];j++){const FpCrackSeg &s=l.seg[q][j];
    ImVec2 a(gUiPresentX+s.x0/16.f*sx,gUiPresentY+s.y0/16.f*sy),b(gUiPresentX+s.x1/16.f*sx,gUiPresentY+s.y1/16.f*sy);
    d->AddLine(a,b,IM_COL32(layer[k].r,layer[k].g,layer[k].b,(int)(s.alpha*layer[k].alpha)),fmaxf(1.f,s.width/16.f*sy*layer[k].width));}
  }
  d->PopClipRect();
 }
}
/* Round 169: the techniques of whoever plays each view, with their buttons and their cost, while the charge button is
   held (hud_moves: 0 never, 1 with the charge button, 2 always). What cannot be paid for now is grey. */
static float sMhMoves[FP_VIEWS];
static float mh_moves_shown(const FpState &st,int q){
 static double at[FP_VIEWS];const int how=Port_Setting("hud_moves",1);const FpView &v=st.view[q];bool any=false;
 for(int i=0;i<FP_MOVES;i++)any|=v.move[i].name[0]!=0;
 const bool want=st.gauges&&!st.paused&&any&&(how==2||(how==1&&v.chargeHeld));const double now=ImGui::GetTime();
 const float dt=(float)(now-at[q]);at[q]=now;
 sMhMoves[q]=mh_clamp(sMhMoves[q]+(want?1:-1)*(dt<0||dt>.2f?.2f:dt)*7);
 return any?sMhMoves[q]:0;
}
static void mh_moves(ImDrawList *d,const FpState &st,int q,ImVec2 lo,ImVec2 hi,float show){
 const FpView &v=st.view[q];const float u=ImMin((hi.y-lo.y)/448.f*(st.viewCount>1?1.25f:1.f),(hi.x-lo.x)/400.f)*mh_clamp(Port_Setting("hud_moves_scale",100)/100.f,.5f,1.6f);
 int n=0;for(int i=0;i<FP_MOVES;i++)n+=v.move[i].name[0]!=0;
 const float rowH=25*u,w=186*u,ease=1-(1-show)*(1-show),x0=lo.x+10*u-(1-ease)*(w+60*u);float y=hi.y-52*u-n*rowH;const int al=(int)(255*show);
 for(int i=0;i<FP_MOVES;i++){const FpMove &m=v.move[i];if(!m.name[0])continue;
  const bool ki=i>=2;const float x=x0+38*u,lean=6*u;
  const ImVec2 p[4]={ImVec2(x+lean,y),ImVec2(x+w+lean,y),ImVec2(x+w,y+21*u),ImVec2(x,y+21*u)};
  d->AddConvexPolyFilled(p,4,IM_COL32(18,28,42,al*220/255));d->AddPolyline(p,4,i==4?IM_COL32(255,150,80,al):ki?IM_COL32(233,196,106,al*200/255):IM_COL32(110,170,220,al*200/255),ImDrawFlags_Closed,1.1f*u);
  if(i==1||i==3)mod_pad_glyph(d,MP_UP,ImVec2(x0+9*u,y+10*u),u*.9f);else if(i==4)mod_pad_glyph(d,MP_DOWN,ImVec2(x0+9*u,y+10*u),u*.9f);
  mod_pad_glyph(d,ki?MP_TRIANGLE:MP_CIRCLE,ImVec2(x0+27*u,y+10*u),u*.95f);
  const ImU32 col=!m.usable?IM_COL32(150,155,165,al):i==4?IM_COL32(255,190,130,al):ki?IM_COL32(255,224,150,al):IM_COL32(255,255,255,al);
  char cost[24];if(ki)snprintf(cost,sizeof(cost),"%g",(m.cost+500)/1000/20.0);else snprintf(cost,sizeof(cost),"%d",(m.cost+50000)/100000);
  mh_text(d,ImVec2(x+10*u,y+5*u),10.5f*u,col,m.name,false,w-50*u);
  if(ki)d->AddRectFilled(ImVec2(x+w-35*u,y+8*u),ImVec2(x+w-27*u,y+13*u),m.usable?IM_COL32(242,194,27,al):IM_COL32(110,95,45,al),u);
  else d->AddCircleFilled(ImVec2(x+w-31*u,y+10.5f*u),3.6f*u,m.usable?IM_COL32(120,200,255,al):IM_COL32(70,95,115,al),12);
  mh_text(d,ImVec2(x+w-22*u,y+5*u),10.5f*u,col,cost,false,24*u);
  y+=rowH;}
}
#include "mod_battle_hud_modern.inc" /* round 169 */
extern "C" int Port_RumbleRow(int place,int *chara,int *costume,int *kos,int *pad);
static bool mod_battle_hud_visible(){static FpState st;if(!PortPanels_Read(&st)||!st.battle)return false;{int a,b,c,e;if(Port_RumbleRow(0,&a,&b,&c,&e))return true;}for(int q=0;q<FP_VIEWS;q++)if(sMhMoves[q]>0||(st.gauges&&(Port_Setting("hud_moves",1)==2||(st.view[q].chargeHeld&&Port_Setting("hud_moves",1)))))return true;if(bulmaHudOn.load()||mh_defuse_any(st))return true;if(!st.gauges)return false;if(Port_Setting("mod_hud_style",1))return true;for(int q=0;q<st.viewCount;q++)if(st.view[q].takeover)return true;for(int i=0;i<st.actorCount;i++)if(st.reviveRing[i].active)return true;for(int i=0;i<st.actorCount;i++)if(st.actor[i].present&&(st.actor[i].fusionAccept||st.actor[i].fusionSeconds>0||st.actor[i].assistState||st.actor[i].assistHelpers||st.actor[i].reviveProgress||st.actor[i].reviveInsufficient||st.actor[i].reviveRecovering))return true;return false;}
/* Round 194: the mode of the main menu this fight belongs to (tower, waves, Royal Rumble), under the clock. */
extern "C" int Port_ModeBadge(char *out,int n);
static void mh_mode_badge(ImDrawList *d){char line[96];if(!Port_ModeBadge(line,sizeof(line)))return;
 float sy=gUiPresentH/448.f,size=11*sy,x=gUiPresentX+gUiPresentW*.5f,y=gUiPresentY+62*sy;ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 float w=font->CalcTextSizeA(size,10000,0,line).x*.5f+9*sy;
 d->AddRectFilled(ImVec2(x-w,y-2*sy),ImVec2(x+w,y+size+3*sy),IM_COL32(8,14,30,165),4*sy);d->AddRect(ImVec2(x-w,y-2*sy),ImVec2(x+w,y+size+3*sy),IM_COL32(255,196,64,190),4*sy,0,fmaxf(1.f,sy));
 mh_text(d,ImVec2(x,y),size,IM_COL32(255,232,170,255),line,true);}
/* Round 211: the standings of a Royal Rumble, when it is over: the first eight, and the players wherever they came. */
extern "C" int Port_RumbleRow(int place,int *chara,int *costume,int *kos,int *pad);
static void mh_rumble_table(ImDrawList *d){int c,o,kos,pad,all=Port_RumbleRow(0,&c,&o,&kos,&pad);if(!all)return;
 const bool es=Port_Setting("mod_language",1)==1;const float sy=gUiPresentH/448.f,rowH=17*sy,w=205*sy,x=gUiPresentX+gUiPresentW-w-10*sy;int rows[13],n=0;
 for(int i=0;i<all&&n<12;i++){if(!Port_RumbleRow(i,&c,&o,&kos,&pad))break;if(i<8||pad)rows[n++]=i;}
 float y=gUiPresentY+70*sy,h=(24*sy+n*rowH+6*sy);char line[120];
 d->AddRectFilled(ImVec2(x,y),ImVec2(x+w,y+h),IM_COL32(8,14,30,205),5*sy);d->AddRect(ImVec2(x,y),ImVec2(x+w,y+h),IM_COL32(255,196,64,200),5*sy,0,fmaxf(1.f,sy));
 mh_text(d,ImVec2(x+w*.5f,y+5*sy),13*sy,IM_COL32(255,214,92,255),es?"CLASIFICACI\303\223N":"STANDINGS",true);
 for(int j=0;j<n;j++){if(!Port_RumbleRow(rows[j],&c,&o,&kos,&pad))break;const float ry=y+24*sy+j*rowH;const ImU32 col=pad?IM_COL32(120,214,255,255):rows[j]==0?IM_COL32(255,224,110,255):IM_COL32(240,240,246,255);
  const char *name=Port_CharaName(c);char who[16]="";if(pad)snprintf(who,sizeof(who),"P%d ",pad);
  snprintf(line,sizeof(line),"%d. %s%s",rows[j]+1,who,name&&*name?name:"?");mh_text(d,ImVec2(x+8*sy,ry),11*sy,col,line,false,w-58*sy);
  snprintf(line,sizeof(line),"%d KO",kos);mh_text(d,ImVec2(x+w-42*sy,ry),11*sy,col,line,false,38*sy);}}
static void mod_battle_hud_draw(){
 MhTiming timing;
 static FpState st;static float phase;int mode=Port_Setting("mod_hud_style",1);if(!PortPanels_Read(&st)||!st.battle||gUiPresentW<=0||gUiPresentH<=0)return;
 if(mh_defuse_any(st))mh_defuse_lights(ImGui::GetBackgroundDrawList(),st,gUiPresentW/512.f,gUiPresentH/448.f);
 mh_rumble_table(ImGui::GetBackgroundDrawList());
 if(!st.gauges){memset(sMhTrail,0,sizeof(sMhTrail));return;}
 for(int i=0;i<FP_ACTORS;i++){if(i>=st.actorCount||!st.actor[i].present){sMhTrail[i].ready=0;continue;}const FpActor&a=st.actor[i];HT_Update(sMhTrail+i,a.chara,a.costume,a.hp,a.hpMax,st.paused?0:ImGui::GetIO().DeltaTime);}
 sMhConfig={mh_clamp(Port_Setting("mod_hud_background_percent",100)/100.f),Port_Setting("show_hud_portraits",1)!=0,Port_Setting("show_fusion_control_owner",1)!=0,Port_Setting("show_fusion_control_countdown",1)!=0,Port_Setting("show_fusion_timer",1)!=0,Port_Setting("mod_language",1)==1,Port_Setting("coop_fusion_controls",0)};
 float opacity=mh_clamp(Port_Setting("mod_hud_opacity_percent",100)/100.f);if(mode!=0&&opacity<=0)return;
 float sx=gUiPresentW/512.f,sy=gUiPresentH/448.f;bool layered=Port_Setting("hud_layered_gauges",1)!=0,fx=Port_Setting("show_hud_sparking_effects",1)!=0,names=Port_Setting("mod_hud_names",1)!=0;
 if(!st.paused)phase=(float)ImGui::GetTime();float scale=mh_clamp(Port_Setting("mod_hud_scale_percent",100)/100.f,.5f,2.2f);bool hex=mode==2||mode==5,over=mode==1||mode==2||mode==4||mode==5,panels=mode>=3&&mode<=5;
 ImDrawList *d=ImGui::GetBackgroundDrawList();++sMhStamp;if(st.viewCount==1)mh_mode_badge(d);
 for(int q=0;q<st.viewCount;q++){
  const FpView &v=st.view[q];ImVec2 lo(gUiPresentX+v.x*sx,gUiPresentY+v.y*sy),hi(lo.x+v.w*sx,lo.y+v.h*sy);d->PushClipRect(lo,hi,true);int vertexStart=d->VtxBuffer.Size;
  if(bulmaHudOn.load()){
    float u=ImMin(sy,(hi.x-lo.x)/270.f);
    bulmaClocks(d,lo,hi,u,mode==0);
    if(mode==0){bulmaReserveBadge(d,lo,hi,u,v.me,v.target);bulmaMarked(d,v.me,ImVec2(lo.x+62*u,lo.y+48*u),8*u);bulmaMarked(d,v.target,ImVec2(hi.x-62*u,lo.y+48*u),8*u);}
  }
  if(Port_Setting("show_revive_ring",1))for(int i=0;i<st.actorCount;i++){
   const FpReviveRing&ring=st.reviveRing[i];if(!ring.active||v.me<0||v.me>=st.actorCount||ring.team!=st.actor[v.me].team)continue;
   int opacity=Port_Setting("revive_ring_opacity_percent",45);opacity=opacity<0?0:opacity>100?100:opacity;
   for(int j=0;j<24;j++)if(ring.visible[q][j]&&ring.visible[q][j+1]){
    ImVec2 a(gUiPresentX+ring.x[q][j]*sx,gUiPresentY+ring.y[q][j]*sy),b(gUiPresentX+ring.x[q][j+1]*sx,gUiPresentY+ring.y[q][j+1]*sy);
    d->AddLine(a,b,IM_COL32(126,255,185,opacity*255/100),fmaxf(1.f,sy*1.4f));
   }
  }
  if(over)for(int i=0;i<st.actorCount;i++){
   const FpActor &a=st.actor[i];if(!a.present||!a.visible[q])continue;
   float r=fminf(23*sy*scale*(st.viewCount>2?.85f:1.f),fminf(hi.x-lo.x,hi.y-lo.y)*.12f);
   ImVec2 head(gUiPresentX+a.x[q]*sx,gUiPresentY+a.y[q]*sy);
   // Do not pin an off-screen actor to an unrelated cinematic position.
   if(head.x<lo.x||head.x>hi.x||head.y<lo.y||head.y>hi.y)continue;
   float k=r/17,extra=a.fusionSeconds>0&&sMhConfig.timer?1:0;
   float below=r+(names?(extra?31:23):(extra?23:14))*k,info=r+(extra?35:27)*k;
   if(a.fusionMove>=0&&sMhConfig.owner){below=fmaxf(below,info+6*k);info+=9*k;if(sMhConfig.countdown&&sMhConfig.controls!=4&&sMhConfig.controls!=5){below=fmaxf(below,info+6*k);info+=9*k;}}
   if(a.assistKind&&(a.assistState||a.assistHelpers||a.assistMove[0]))below=fmaxf(below,info+9*k);
   float above=r+(a.fusionAccept?40:a.reviveProgress||a.reviveInsufficient||a.reviveRecovering?29:extra?13:9)*k;
   // Anchor the lowest label above the head, never clamp it down onto the model.
   ImVec2 c(roundf(mh_clamp(head.x,lo.x+r*1.8f,hi.x-r*1.8f)),roundf(head.y-below-22*sy*scale));
   if(c.y-above<lo.y||c.y+below>hi.y)continue;
   mh_gauge(d,a,c,r,hex,layered,phase,fx,true,i);
   bulmaMarked(d,i,ImVec2(c.x-r*1.36f,c.y+r*.36f),r*.44f);
   if(i==v.target&&a.hp>0)mh_target(d,c,r);
   if(names)mh_text(d,ImVec2(c.x,c.y+r+(a.fusionSeconds>0&&sMhConfig.timer?25:17)*(r/17)),6*(r/17),IM_COL32(232,244,255,245),a.name,true,110*(r/17));
  }
  if(mode==6)mm_view(d,st,q,lo,hi,names,scale,phase,fx);
  if(panels)for(int role=0;role<2;role++){
   int who=role?v.target:v.me;if(who<0||who>=st.actorCount||!st.actor[who].present)continue;const FpActor &a=st.actor[who];
   float k=sy*scale*(st.viewCount>2?.65f:.85f),w=fminf(118*k,(hi.x-lo.x)*.46f),h=50*k,x=role?hi.x-w-5*k:lo.x+5*k,y=lo.y+6*k;
   d->AddRectFilled(ImVec2(x,y),ImVec2(x+w,y+h),IM_COL32(10,24,42,(int)(118*sMhConfig.background)),8*k);d->AddLine(ImVec2(x+6*k,y+h),ImVec2(x+w-6*k,y+h),IM_COL32(225,182,80,165),k);
   mh_gauge(d,a,ImVec2(x+24*k,y+24*k),17*k,hex,layered,phase,fx,false,who);
   bulmaMarked(d,who,ImVec2(x+9*k,y+41*k),7*k);
   if(names)mh_text(d,ImVec2(x+46*k,y+8*k),8*k,IM_COL32(237,246,255,255),a.name,false,w-50*k);
   char hp[32],maxHp[32],value[80];
   Port_FormatPowerInteger(a.hp,hp,sizeof(hp));
   Port_FormatPowerInteger(a.hpMax,maxHp,sizeof(maxHp));
   snprintf(value,sizeof(value),"%s / %s",hp,maxHp);mh_text(d,ImVec2(x+46*k,y+21*k),7*k,sMhTrail[who].notice>0&&sMhTrail[who].delta<0?IM_COL32(255,85,75,255):IM_COL32(123,241,164,255),value,false,w-50*k);
   snprintf(value,sizeof(value),"Ki %.1f",a.ki/20000.f);mh_text(d,ImVec2(x+46*k,y+32*k),7*k,IM_COL32(112,211,255,255),value);
  }
  if(mode==0&&v.me>=0&&v.me<st.actorCount){const FpActor&a=st.actor[v.me];if(a.assistKind&&(a.assistState||a.assistHelpers||a.assistMove[0])){
   bool es=sMhConfig.es;char hint[96];const char*kind=a.assistKind==1?(es?"rayo":"beam"):a.assistKind==2?(es?"acometida":"rush"):a.assistMove[0]?a.assistMove:(es?"definitivo":"ultimate");
   if(a.assistState==1)snprintf(hint,sizeof(hint),es?"R3: ayudar (%s)":"R3: assist (%s)",kind);
   else if(a.assistState==4)snprintf(hint,sizeof(hint),"%s",es?"R3: pedir ayuda":"R3: call a partner");
   else if(a.assistState)snprintf(hint,sizeof(hint),es?"Asistencia: %s":"Assisting: %s",kind);
   else if(!a.assistHelpers)snprintf(hint,sizeof(hint),es?"Definitivo: %s":"Ultimate: %s",kind);
   else snprintf(hint,sizeof(hint),es?"%s: %d ayudantes":"%s: %d helpers",kind,a.assistHelpers);
   mh_text(d,ImVec2(lo.x+8*sy,hi.y-42*sy),10*sy,IM_COL32(255,221,135,255),hint,false,hi.x-lo.x-16*sy);
  }}
  if(mode==0&&v.me>=0&&v.me<st.actorCount){const FpActor &a=st.actor[v.me];
   if(a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering){bool es=sMhConfig.es;char hint[96];
    if(a.reviveRecovering)snprintf(hint,sizeof(hint),"%s",es?"Recuperándose":"Recovering");
    else if(a.reviveInsufficient)snprintf(hint,sizeof(hint),"%s",es?"Reanimación: faltan reservas":"Revival: need stocks");
    else snprintf(hint,sizeof(hint),es?"Reanimando %d%%":"Reviving %d%%",a.reviveProgress/10);
    mh_text(d,ImVec2(lo.x+8*sy,hi.y-26*sy),10*sy,IM_COL32(124,255,192,255),hint,false,hi.x-lo.x-16*sy);
   }
  }
  if(v.me>=0&&v.me<st.actorCount&&st.actor[v.me].chaseKind){const FpActor&a=st.actor[v.me];bool es=sMhConfig.es,fin=a.chaseKind==2,go=a.chaseKind==3; /* round 131: team chase; round 132: after a throw or a clash */
   const float cx=lo.x+(hi.x-lo.x)*.5f,cy=lo.y+(hi.y-lo.y)*.70f,hw=46*sy,gl=mh_clamp(a.chaseLeft/1000.f);const ImU32 col=fin?IM_COL32(255,214,92,255):IM_COL32(150,226,255,255);
   mod_pad_glyph(d,fin?MP_TRIANGLE:MP_CROSS,ImVec2(go?cx-11*sy:cx,cy-13*sy),sy);if(go)mod_pad_glyph(d,MP_TRIANGLE,ImVec2(cx+11*sy,cy-13*sy),sy);
   mh_text(d,ImVec2(cx,cy),11*sy,col,fin?(es?"¡REMATE EN EQUIPO!":"TEAM FINISH!"):go?(es?"¡SIGUE EL COMBO!":"KEEP GOING!"):(es?"¡PERSECUCIÓN!":"CHASE!"),true,hi.x-lo.x-16*sy);
   mh_mini_bar(d,ImVec2(cx-hw,cy+13*sy),ImVec2(cx+hw,cy+16.4f*sy),gl,col,sy,phase);
  }
  if(v.takeover){bool es=sMhConfig.es;
   const char*hint=v.takeover==2?(es?"Control del aliado activado":"Teammate control activated"):(es?"L2 + Cuadrado: controlar aliado":"L2 + Square: take over teammate");
   mh_text(d,ImVec2(lo.x+(hi.x-lo.x)*.5f,hi.y-22*sy),10*sy,IM_COL32(255,221,135,255),hint,true,hi.x-lo.x-16*sy);
  }
  if(mode==0)for(int i=0;i<st.actorCount;i++){const FpActor&a=st.actor[i];if(a.present&&a.fusionAccept&&a.visible[q]){
   float x=gUiPresentX+a.x[q]*sx,y=gUiPresentY+a.y[q]*sy;ImVec2 c(x,y-24*sy);d->AddCircleFilled(c,9*sy,IM_COL32(12,22,38,220),20);d->AddCircle(c,9*sy,IM_COL32(255,218,120,245),20,sy);mh_text(d,ImVec2(c.x,c.y-4*sy),8*sy,IM_COL32(255,240,195,255),"R3",true);
  }}
  // Normal-HUD players still see a readable fusion countdown, independent of replacement gauges.
  if(mode==0&&sMhConfig.timer)for(int role=0;role<2;role++){
   int who=role?v.target:v.me;if(who<0||who>=st.actorCount||!st.actor[who].present||st.actor[who].fusionSeconds<=0)continue;
   char text[48];int secs=st.actor[who].fusionSeconds;snprintf(text,sizeof(text),sMhConfig.es?"Fusión %d:%02d":"Fusion %d:%02d",secs/60,secs%60);
   mh_text(d,ImVec2(role?hi.x-75*sy:lo.x+6*sy,lo.y+56*sy),9*sy,IM_COL32(255,215,104,255),text);
  }
  // Apply opacity to this viewport's vertices only, including portraits/text.
  if(mode!=0&&opacity<1){
   for(int j=vertexStart;j<d->VtxBuffer.Size;j++){ImU32 &col=d->VtxBuffer[j].col;int alpha=(col>>IM_COL32_A_SHIFT)&255;col=(col&~IM_COL32_A_MASK)|((ImU32)(alpha*opacity)<<IM_COL32_A_SHIFT);}}
  if(const float show=mh_moves_shown(st,q))mh_moves(d,st,q,lo,hi,show);
  d->PopClipRect();
 }
}
