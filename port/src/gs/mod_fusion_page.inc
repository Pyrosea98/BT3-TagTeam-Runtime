// Round 135: the page of fusions of the select (START on a fighter). The rows come from mod_fusion_book.inc.
static void ms_fusion_name(char *out,size_t n,int chara){
 const char *name=chara>=0?Port_CharaName(chara):"";snprintf(out,n,"%s",name?name:"");
 char *cut=strchr(out,'[');if(!cut)cut=strchr(out,',');if(cut)*cut=0;
}
static void ms_fusion_outfits(char *out,size_t n,int chara,int mask,bool es){
 if(mask&256){snprintf(out,n,"%s",es?"cualquier traje":"any costume");return;}
 int count=0,at=0;for(int i=0;i<8;i++)count+=mask>>i&1;
 at=snprintf(out,n,"%s",count>1?(es?"Trajes ":"Costumes "):(es?"Traje ":"Costume "));
 for(int i=0,done=0;i<8;i++)if(mask>>i&1){
  done++;at+=snprintf(out+at,at<(int)n?n-at:0,"%s%d",done==1?"":done==count?(es?" y ":" and "):", ",B8CostumeDisplayNumber(chara,i));
 }
}
static void ms_fusion_page(const MsView &v,ImDrawList *d,ImFont *font,ImVec2 sz,float k,bool es){
 const ImU32 white=IM_COL32(249,241,230,255),gold=IM_COL32(255,209,83,255),pink=IM_COL32(234,119,177,255),blue=IM_COL32(120,190,255,255);
 const float edge=40*k,w=sz.x-edge*2,rowH=74*k,top=132*k;
 auto text=[&](const char*s,float x,float y,float fs,ImU32 c,float fit){fs*=k;float tw=font->CalcTextSizeA(fs,10000,0,s).x;if(tw>fit&&tw>0)fs*=fit/tw;d->AddText(font,fs,ImVec2(x,y),c,s);};
 auto chip=[&](int chara,int costume,float x,float y,float s){
  d->AddRectFilled(ImVec2(x,y),ImVec2(x+s,y+s),IM_COL32(80,45,74,220),5*k);
  if(auto*t=ms_art(Port_Beta8CostumeIdentity(chara,costume)))d->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(x,y),ImVec2(x+s,y+s));
 };
 auto first=[](int mask){for(int i=0;i<8;i++)if(mask>>i&1)return i;return 0;};
 char name[180],line[420],outfits[80];
 d->AddRectFilled(ImVec2(0,0),sz,IM_COL32(20,12,28,246));
 ms_fusion_name(name,sizeof(name),v.fus_chara);
 chip(v.fus_chara,0,edge,28*k,64*k);
 text(es?"FUSIONES":"FUSIONS",edge+78*k,30*k,17,pink,w);
 text(name,edge+78*k,50*k,30,gold,w-90*k);
 d->AddLine(ImVec2(edge,108*k),ImVec2(sz.x-edge,108*k),gold,1.3f*k);
 if(v.fus_count<1)text(es?"Este personaje no se fusiona con nadie.":"This fighter does not fuse with anyone.",edge,top+20*k,22,white,w);
 for(int i=0;i<7&&v.fus_top+i<v.fus_count;i++){
  const MsFusion &f=v.fus[v.fus_top+i];
  const float y=top+i*rowH,h=rowH-8*k,s=h-10*k,half=w*.5f;
  d->AddRectFilled(ImVec2(edge,y),ImVec2(edge+w,y+h),IM_COL32(62,33,62,225),7*k);
  chip(f.partner,first(f.his),edge+8*k,y+5*k,s);
  ms_fusion_name(name,sizeof(name),f.with);snprintf(line,sizeof(line),es?"Con %s":"With %s",name);
  text(line,edge+s+20*k,y+7*k,19,white,half-s-50*k);
  ms_fusion_outfits(outfits,sizeof(outfits),f.with,f.his,es);
  text(outfits,edge+s+20*k,y+34*k,14,gold,half-s-50*k);
  const float x=edge+half;
  d->AddTriangleFilled(ImVec2(x-14*k,y+h*.5f-9*k),ImVec2(x-14*k,y+h*.5f+9*k),ImVec2(x,y+h*.5f),pink);
  chip(f.result,f.outfit<0?0:f.outfit,x+14*k,y+5*k,s);
  ms_fusion_name(name,sizeof(name),f.result);
  if(f.outfit>=0)snprintf(line,sizeof(line),es?"%s · Traje %d":"%s · Costume %d",name,B8CostumeDisplayNumber(f.result,f.outfit));else snprintf(line,sizeof(line),"%s",name);
  text(line,x+s+26*k,y+7*k,19,gold,half-s-36*k);
  ms_fusion_outfits(outfits,sizeof(outfits),v.fus_chara,f.mine,es);
  if(f.from!=v.fus_chara){ms_fusion_name(name,sizeof(name),f.from);snprintf(line,sizeof(line),es?"%s  ·  llevando %s, en %s":"%s  ·  wearing %s, as %s",f.seq==2?"Potara":es?"Danza":"Dance",outfits,name);}
  else snprintf(line,sizeof(line),es?"%s  ·  llevando %s":"%s  ·  wearing %s",f.seq==2?"Potara":es?"Danza":"Dance",outfits);
  text(line,x+s+26*k,y+34*k,14,f.seq==2?blue:pink,half-s-36*k);
 }
 if(v.fus_count>7){snprintf(line,sizeof(line),es?"%d a %d de %d":"%d to %d of %d",v.fus_top+1,SDL_min(v.fus_top+7,v.fus_count),v.fus_count);text(line,edge,top+7*rowH+2*k,14,white,w);}
 ModPadHint hints[]={{MP_UD,es?"Bajar":"Scroll"},{MP_START,es?"Cerrar":"Close"},{MP_L1R1,es?"Otro con fusiones":"Another with fusions"}};
 mod_pad_hints(d,ImVec2(edge,sz.y-30*k),w,k,hints,v.phase==1?3:2);
}
