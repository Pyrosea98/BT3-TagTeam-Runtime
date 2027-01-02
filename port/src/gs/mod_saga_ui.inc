// Round 199: the grid by sagas, drawn (Pyrosea98's page, nightly of 31-12-2026, on our menu's own pieces; the covers are the
// ones the story menu already has, the rest stand a fighter on a card).
static const char *sg_name(int g,bool es){
 static const char *const n[SG_COUNT][2]={{"Todos","All"},{"Dragon Ball","Dragon Ball"},{"Saiyan","Saiyan"},{"Freezer","Frieza"},{"Cell","Cell"},{"Buu","Buu"},{"Películas","Movies"},{"GT","GT"},
  {"Super","Super"},{"Daima","Daima"},{"Heroes","Heroes"},{"What-If","What-If"},{"New Hope","New Hope"},{"Kakumei","Kakumei"},{"Invitados","Guests"},{"Multiverse","Multiverse"}};
 return n[g][es?0:1];
}
static void sg_cover(ImDrawList *d,int g,ImVec2 a,float side){
 static const int chapter[SG_COUNT]={-1,6,0,1,2,3,4,5,-1,-1,-1,7,-1,-1,-1,-1},face[SG_COUNT]={0,11,29,85,105,117,129,7,377,161,178,215,863,1166,825,683};
 static SDL_GPUTexture *art[12]={};static bool tried[12]={};const ImVec2 b(a.x+side,a.y+side);
 const int ch=g==SG_HOPE?8:g==SG_KAKUMEI?9:g==SG_MV?10:g==SG_SUPER?11:chapter[g]; /* 8 on: the covers of the comics, only if the player has put them there */
 if(ch>=0){if(!tried[ch]){char p[48];tried[ch]=true;if(ch<8)snprintf(p,sizeof(p),"history-v2/saga-%d",ch);else snprintf(p,sizeof(p),"history-v2/saga-%s",ch==8?"hope":ch==9?"kakumei":ch==10?"multiverse":"super");art[ch]=mod_menu_art(p);}
  if(art[ch]){d->AddImage(ImTextureRef((ImTextureID)(intptr_t)art[ch]),a,b);return;}}
 d->AddRectFilledMultiColor(a,b,IM_COL32(120,62,70,235),IM_COL32(74,36,84,235),IM_COL32(38,18,52,235),IM_COL32(64,30,58,235));
 if(SDL_GPUTexture *t=ms_art(face[g],false))d->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),a,b);
}
static void sg_draw(const MsView &v,ImDrawList *d,ImFont *font,ImVec2 sz,float k,bool es){
 const ImU32 white=IM_COL32(249,241,230,255),gold=IM_COL32(255,209,83,255);const float edge=24*k,left=sz.x*.44f;char s[120];
 auto label=[&](const char *t,float x,float y,float fs,float fit,ImU32 c){float w=font->CalcTextSizeA(fs,10000,0,t).x;if(w>fit&&w>0){fs*=fit/w;w=fit;}
  d->AddText(font,fs,ImVec2(x-w*.5f+k,y-fs*.5f+1.4f*k),IM_COL32(9,5,19,225),t);d->AddText(font,fs,ImVec2(x-w*.5f,y-fs*.5f),c,t);};
 auto click=[&](ImVec2 a,ImVec2 b,int cmd){const bool over=ImGui::IsMouseHoveringRect(a,b);if(over&&ImGui::IsMouseClicked(0))sMsMouse.store(cmd,std::memory_order_release);return over;};
 if(!v.sagaMenu){ /* over the grid: the saga, and the ones beside it */
  const float w=250*k,h=25*k,x=left-edge-w,y=88*k;
  for(int i=0;i<3;i++){const ImVec2 a(x+(i==0?0:i==1?30*k:w-28*k),y),b(x+(i==0?28*k:i==1?w-30*k:w),y+h);
   const bool over=click(a,b,i==1?6100:i==0?6101:6102);d->AddRectFilled(a,b,over?IM_COL32(135,73,76,235):IM_COL32(62,33,62,225),4*k);d->AddRect(a,b,IM_COL32(197,138,82,110),4*k,0,k);
   if(i==1){snprintf(s,sizeof(s),"%s · %d",sg_name(v.saga,es),v.sagaCount[v.saga]);label(s,(a.x+b.x)*.5f,y+h*.5f,15*k,b.x-a.x-12*k,gold);}
   else{const float cx=(a.x+b.x)*.5f,cy=y+h*.5f,t=(i?5:-5)*k;d->AddTriangleFilled(ImVec2(cx-t,cy-6*k),ImVec2(cx-t,cy+6*k),ImVec2(cx+t,cy),gold);}}
  return;
 }
 const float step=(left-2*edge)/4.f,h=SDL_min(step,(sz.y-180*k-128*k)/4.f);int n=0;
 d->AddRectFilled(ImVec2(0,82*k),ImVec2(left,sz.y-180*k),IM_COL32(29,16,38,250));
 label(es?"ELIGE UNA SAGA":"CHOOSE A SAGA",left*.5f,104*k,20*k,left-edge*2,gold);
 for(int g=0;g<SG_COUNT;g++)if(v.sagaCount[g]){
  const float x=edge+(n%4)*step,y=124*k+(n/4)*h,bw=step-6*k,bh=h-6*k,side=SDL_min(bw-8*k,bh-24*k);n++;
  const ImVec2 a(x,y),b(x+bw,y+bh);const bool on=g==v.sagaFocus,over=click(a,b,6000+g);
  d->AddRectFilled(a,b,on?IM_COL32(135,73,76,245):over?IM_COL32(104,58,74,240):IM_COL32(67,37,67,230),5*k);
  sg_cover(d,g,ImVec2(x+(bw-side)*.5f,y+4*k),side);
  d->AddRect(a,b,on?gold:IM_COL32(197,138,82,90),5*k,0,(on?2.5f:1.f)*k);
  label(sg_name(g,es),x+bw*.5f,b.y-11*k,14*k,bw-6*k,on?gold:white);
 }
 snprintf(s,sizeof(s),es?"%s: %d personajes   ·   X entra   ·   Triángulo cierra":"%s: %d fighters   ·   X opens   ·   Triangle closes",sg_name(v.sagaFocus,es),v.sagaCount[v.sagaFocus]);
 label(s,left*.5f,sz.y-188*k,14*k,left-edge*2,white);
}
