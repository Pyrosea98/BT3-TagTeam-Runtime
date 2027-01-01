static SDL_GPUTexture *sg_print(){
 static SDL_GPUTexture *art=nullptr;static bool checked=false;
 if(!checked){
  checked=true;
  SDL_Surface *png=SDL_LoadPNG("assets/mega/sagas.png");
  if(png){
   SDL_Surface *rgba=SDL_ConvertSurface(png,SDL_PIXELFORMAT_RGBA32);SDL_DestroySurface(png);
   if(rgba){
    size_t row=rgba->w*4u;
    auto *pixels=(uint8_t*)malloc(row*rgba->h);
    if(pixels){
     for(int y=0;y<rgba->h;y++)memcpy(pixels+y*row,(uint8_t*)rgba->pixels+y*rgba->pitch,row);
     art=Ui_Texture(pixels,rgba->w,rgba->h);
    }
    SDL_DestroySurface(rgba);
   }
  }
 }
 return art;
}
static const char *sg_name(int g,bool es){
 static const char *names[SG_COUNT]={"Todos","Dragon Ball","Saiyan","Freezer","Cell","Buu","Películas","GT","Super","Daima","AF","Heroes","What-If","Multiverse","Otros"};
 if(!es){if(g==SG_ALL)return "All";if(g==SG_FILM)return "Movies";if(g==SG_NAMEK)return "Frieza";if(g==SG_OTHER)return "Other";}
 return names[g];
}
static void sg_cover(ImDrawList *d,int g,ImVec2 a,float side){
 static const int chapter[SG_COUNT]={-1,6,0,1,2,3,4,5,-1,-1,-1,-1,7,-1,-1};
 static SDL_GPUTexture *original[8]={};static bool loaded[8]={};
 ImVec2 b(a.x+side,a.y+side);
 static SDL_GPUTexture *cover[SG_COUNT]={};static bool tried[SG_COUNT]={};
 static const char *file[SG_COUNT]={"Todos","Dragon-Ball","Saiyan","Freezer","Cell","Buu","Peliculas","GT","Super","Daima","AF","Heroes","What-If","Multiverse",nullptr};
 if(!tried[g]&&file[g]){
  tried[g]=true;
  char path[96];snprintf(path,sizeof(path),"assets/mega/sagas/%s.png",file[g]);
  SDL_Surface *png=SDL_LoadPNG(path);
  if(png){
   SDL_Surface *rgba=SDL_ConvertSurface(png,SDL_PIXELFORMAT_RGBA32);SDL_DestroySurface(png);
   if(rgba){
    size_t row=rgba->w*4u;
    auto *pixels=(uint8_t*)malloc(row*rgba->h);
    if(pixels){
     for(int y=0;y<rgba->h;y++)memcpy(pixels+y*row,(uint8_t*)rgba->pixels+y*rgba->pitch,row);
     cover[g]=Ui_Texture(pixels,rgba->w,rgba->h);
    }
    SDL_DestroySurface(rgba);
   }
  }
 }
 if(cover[g]){d->AddImage(ImTextureRef((ImTextureID)(intptr_t)cover[g]),a,b);return;}
 int ch=chapter[g];
 if(ch>=0){
  if(!loaded[ch]){
   loaded[ch]=true;char path[48];snprintf(path,sizeof(path),"history-v2/saga-%d",ch);
   original[ch]=mod_menu_art(path);
  }
  if(original[ch]){d->AddImage(ImTextureRef((ImTextureID)(intptr_t)original[ch]),a,b);return;}
 }
 int tile=g==0?0:g>=8?g-7:7;
 if(auto *atlas=sg_print()){
  float x=(tile%3)/3.f,y=(tile/3)/3.f;
  d->AddImage(ImTextureRef((ImTextureID)(intptr_t)atlas),a,b,ImVec2(x+.004f,y+.004f),ImVec2(x+.329f,y+.329f));
 }
 static const int faces[SG_COUNT]={0,11,29,85,105,117,129,7,164,161,194,178,215,451,34};
 float aspect=1;auto *portrait=rb_portrait(faces[g],0,&aspect);
 if(!portrait){portrait=ms_art(faces[g]);aspect=1;}
 if(portrait){
  float w=side*ImMin(1.f,aspect),h=side*ImMin(1.f,1.f/ImMax(.1f,aspect));
  float x=a.x+(side-w)*.5f;
  d->AddImage(ImTextureRef((ImTextureID)(intptr_t)portrait),ImVec2(x,b.y-h),ImVec2(x+w,b.y));
 }
 d->AddRect(a,b,IM_COL32(23,10,32,255),0,0,1.5f);
}
static void sg_draw(const MsView &v){
 if(v.phase!=1)return;
 bool lib=v.mode>=5&&v.mode<=7,es=Port_Setting("mod_language",1)==1;
 ImDrawList *d=ImGui::GetForegroundDrawList();ImVec2 sz=ImGui::GetIO().DisplaySize;
 float k=sz.y/720.f;
 ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
 auto label=[&](const char *s,float x,float y,float fs,float maxw,ImU32 col){
  float w=font->CalcTextSizeA(fs,10000.f,0,s).x;
  if(w>maxw){fs*=maxw/w;w=maxw;}
  ImVec2 a(x-w*.5f,y-fs*.5f);
  d->AddText(font,fs,ImVec2(a.x+k,a.y+1.4f*k),IM_COL32(9,5,19,225),s);
  d->AddText(font,fs,a,col,s);
 };
 auto hit=[&](ImVec2 a,ImVec2 b,int command){
  bool hover=ImGui::IsMouseHoveringRect(a,b);
  if(hover&&ImGui::IsMouseClicked(0))(lib?sRbCommand:sMsMouse).store(command);
  return hover;
 };
 ImU32 white=IM_COL32(249,241,230,255),gold=IM_COL32(255,209,83,255);
 if(!v.sagaMenu){
  float x=24*k,y=lib?53*k:86*k,w=sz.x*(lib?.5f:.44f)-48*k,h=29*k;
  for(int i=0;i<3;i++){
   float a=i==0?0:i==1?.12f:.88f,b=i==0?.12f:i==1?.88f:1.f;
   ImVec2 lo(x+a*w,y),hi(x+b*w-3*k,y+h);float mid=(lo.x+hi.x)*.5f;
   bool hot=hit(lo,hi,i==1?6100:i==0?6101:6102);
   esencia_menu_card(d,lo.x,lo.y,hi.x-lo.x,h,k,hot);
   if(i!=1){mod_pad_glyph(d,i==0?MP_LEFT:MP_RIGHT,ImVec2(mid,y+h*.5f),k);continue;}
   char s[90];snprintf(s,sizeof(s),"%s    %d / %d",sg_name(v.saga,es),v.cursor/MS_PAGE+1,(v.roster_count+MS_PAGE-1)/MS_PAGE);
   mod_pad_glyph(d,MP_RS_LR,ImVec2(lo.x+31*k,y+h*.5f),k);
   label(s,mid-15*k,y+h*.5f,16*k,hi.x-lo.x-174*k,gold);
   ModPadHint back[]={{MP_TRIANGLE,es?"Sagas":"Sagas"}};
   mod_pad_hints(d,ImVec2(hi.x-76*k,y+7*k),75*k,k,back,1,13);
  }
  if(v.mode==7){
   ImVec2 a(sz.x*.55f,y),b(sz.x-24*k,y+h);
   bool hover=hit(a,b,6103);esencia_menu_card(d,a.x,a.y,b.x-a.x,h,k,hover);
   label(es?"Aleatorio de saga   ·   L3 + X":"Random in saga   ·   L3 + X",(a.x+b.x)/2,y+h/2,15*k,b.x-a.x-10*k,gold);
  }
  return;
 }
 float left=24*k,step=ImMin(138*k,(sz.x*.54f-2*left)/4.f),w=4*step,edge=left+w;
 d->AddRectFilledMultiColor(ImVec2(0,0),ImVec2(edge+120*k,sz.y),IM_COL32(24,9,33,219),IM_COL32(25,10,35,0),IM_COL32(25,10,35,0),IM_COL32(23,9,34,239));
 d->AddRectFilled(ImVec2(0,0),ImVec2(sz.x,72*k),IM_COL32(28,13,35,235));
 d->AddLine(ImVec2(left,72*k),ImVec2(sz.x-left,72*k),gold,1.5f*k);
 d->AddRectFilled(ImVec2(0,650*k),sz,IM_COL32(28,13,35,226));
 d->AddLine(ImVec2(left,650*k),ImVec2(sz.x-left,650*k),IM_COL32(223,170,97,190),k);
 label(es?"ELIGE UNA SAGA":"CHOOSE A SAGA",left+110*k,35*k,28*k,220*k,gold);
 char title[128];snprintf(title,sizeof(title),es?"JUGADOR %d":"PLAYER %d",v.pad+1);
 label(title,sz.x-left-55*k,35*k,20*k,110*k,white);
 int n=0;
 for(int g=0;g<SG_COUNT;g++)if(v.sagaCount[g]){
  float x=left+(n%4)*step,y=(86+140*(n/4))*k,bw=step-8*k,bh=131*k;n++;
  ImVec2 a(x,y),b(x+bw,y+bh);bool focus=g==v.sagaFocus,hot=hit(a,b,6000+g);
  esencia_menu_card(d,x,y,bw,bh,k,focus||hot);
  float side=ImMin(bw-10*k,101*k),cx=x+bw*.5f;
  sg_cover(d,g,ImVec2(cx-side*.5f,y+5*k+(101*k-side)*.5f),side);
  if(focus||hot)d->AddRect(a,b,gold,5*k,0,(focus?2.8f:1.25f)*k);
  label(sg_name(g,es),cx,y+116*k,17*k,bw-8*k,focus?gold:white);
 }
 float cx=sz.x*(v.mode==5?.67f:.735f);
 snprintf(title,sizeof(title),"%s%s",v.sagaFocus>=SG_SAIYAN&&v.sagaFocus<=SG_BUU?"DBZ  /  ":"",sg_name(v.sagaFocus,es));
 esencia_menu_card(d,cx-150*k,554*k,300*k,75*k,k,false);
 label(title,cx,576*k,25*k,278*k,gold);
 snprintf(title,sizeof(title),es?"%d personajes":"%d fighters",v.sagaCount[v.sagaFocus]);
 label(title,cx,607*k,17*k,280*k,white);
 const ModPadHint hints[]={{MP_DPAD,es?"Mover":"Move"},{MP_RS_LR,es?"Cambiar saga":"Change saga"},{MP_CROSS,es?"Entrar":"Open"},{MP_TRIANGLE,es?"Volver":"Back"},{MP_CIRCLE,es?"Salir":"Exit"}};
 mod_pad_hints(d,ImVec2(left,675*k),sz.x-left*2,k,hints,5,17);
}
