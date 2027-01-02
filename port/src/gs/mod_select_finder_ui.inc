// Round 169: what mod_select_finder.inc shows: the finder (left column, the model stays beside it) and the saved teams.
extern "C" int Port_ScenarioActive(void);
static void ms_finder_chip(ImDrawList *d,int chara,int costume,float x,float y,float s){
 const float r=s*.08f;
 d->AddRectFilled(ImVec2(x,y),ImVec2(x+s,y+s),IM_COL32(80,45,74,220),r);
 if(auto*t=ms_art(Port_Beta8CostumeIdentity(chara,costume)))d->AddImage(ImTextureRef((ImTextureID)(intptr_t)t),ImVec2(x,y),ImVec2(x+s,y+s));
}
static void ms_finder_name(char *out,size_t n,int chara,int costume,bool es){
 const char *label=costume>0?Port_Beta8CostumeLabel(chara,costume,es):nullptr;
 if(label&&*label)snprintf(out,n,"%s",label);else ms_fusion_name(out,n,chara);
}
static void ms_finder_keys(const MsView &v,ImDrawList *d,ImFont *font,float x,float y,float w,float k,bool on,bool click){
 static const char keys[]="ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 <";
 const float cw=w/MS_KEYS_X,ch=29*k;
 for(int i=0;keys[i];i++){
  const float cx=x+(i%MS_KEYS_X)*cw,cy=y+(i/MS_KEYS_X)*ch;const ImVec2 a(cx+k,cy+k),b(cx+cw-k,cy+ch-k);
  const bool sel=on&&i==v.key_y*MS_KEYS_X+v.key_x,hover=click&&ImGui::IsMouseHoveringRect(a,b);
  d->AddRectFilled(a,b,sel?IM_COL32(217,141,42,235):hover?IM_COL32(112,71,76,238):IM_COL32(62,33,62,225),4*k);
  char s[4]={keys[i],0,0,0};const float fs=17*k,mx=(a.x+b.x)*.5f,my=(a.y+b.y)*.5f;const ImU32 c=IM_COL32(249,241,230,255);
  if(keys[i]==' ')d->AddLine(ImVec2(mx-7*k,my+5*k),ImVec2(mx+7*k,my+5*k),c,2*k);
  else if(keys[i]=='<'){d->AddLine(ImVec2(mx-8*k,my),ImVec2(mx+8*k,my),c,2*k);d->AddLine(ImVec2(mx-8*k,my),ImVec2(mx-2*k,my-5*k),c,2*k);d->AddLine(ImVec2(mx-8*k,my),ImVec2(mx-2*k,my+5*k),c,2*k);}
  else{const float tw=font->CalcTextSizeA(fs,1000,0,s).x;d->AddText(font,fs,ImVec2(mx-tw*.5f,my-fs*.5f),c,s);}
  if(hover&&ImGui::IsMouseClicked(0))sMsMouse.store(MS_CLICK_KEY+i,std::memory_order_release);
 }
}
static void ms_finder_page(const MsView &v,ImDrawList *d,ImFont *font,ImVec2 sz,float k,bool es){
 const ImU32 white=IM_COL32(249,241,230,255),gold=IM_COL32(255,209,83,255),pink=IM_COL32(234,119,177,255);
 const float edge=24*k,left=sz.x*.44f,w=left-edge*2;char line[200],name[180];
 auto text=[&](const char*s,float x,float y,float fs,ImU32 c,float fit){fs*=k;float tw=font->CalcTextSizeA(fs,10000,0,s).x;if(tw>fit&&tw>0)fs*=fit/tw;d->AddText(font,fs,ImVec2(x,y),c,s);};
 d->AddRectFilled(ImVec2(0,83*k),ImVec2(left,sz.y-180*k),IM_COL32(29,16,38,250));
 d->AddRectFilled(ImVec2(0,sz.y-50*k),sz,IM_COL32(27,13,34,255));
 d->AddRectFilled(ImVec2(edge,92*k),ImVec2(edge+w,124*k),IM_COL32(15,9,22,255),5*k);
 d->AddRect(ImVec2(edge,92*k),ImVec2(edge+w,124*k),gold,5*k,0,1.4f*k);
 const bool blink=(SDL_GetTicks()/450)&1;
 if(v.find_text[0])snprintf(line,sizeof(line),"%s%s",v.find_text,blink?"_":"");else snprintf(line,sizeof(line),"%s",es?"Escribe un nombre…":"Type a name…");
 text(line,edge+10*k,98*k,19,v.find_text[0]?white:IM_COL32(170,150,175,255),w-20*k);
 ms_finder_keys(v,d,font,edge,131*k,w,k,!v.find_list,true);
 const int first=v.find_pick/MS_FOUND_ROWS*MS_FOUND_ROWS;
 if(v.find_count<1)text(es?"No hay nadie con ese nombre.":"Nobody goes by that name.",edge,228*k,17,pink,w);
 else{snprintf(line,sizeof(line),v.find_count>=MS_FOUND?(es?"%d de más de %d":"%d of over %d"):(es?"%d de %d":"%d of %d"),v.find_pick+1,v.find_count);text(line,edge,223*k,13,gold,w);}
 const float top=242*k,rowH=(sz.y-184*k-top)/MS_FOUND_ROWS;
 for(int i=0;i<MS_FOUND_ROWS&&first+i<v.find_count;i++){
  const int at=first+i;const float y=top+i*rowH;const ImVec2 a(edge,y+2*k),b(edge+w,y+rowH-2*k);const bool sel=at==v.find_pick;
  d->AddRectFilled(a,b,sel?IM_COL32(135,73,76,235):IM_COL32(62,33,62,225),5*k);
  if(sel)d->AddRect(a,b,v.find_list?gold:IM_COL32(197,138,82,160),5*k,0,(v.find_list?2.f:1.f)*k);
  const float s=rowH-8*k;ms_finder_chip(d,v.find_chara[at],v.find_costume[at],edge+4*k,y+4*k,s);
  ms_finder_name(name,sizeof(name),v.find_chara[at],v.find_costume[at],es);
  text(name,edge+s+14*k,y+rowH*.5f-10*k,18,white,w-s-22*k);
  if(ImGui::IsMouseHoveringRect(a,b)&&ImGui::IsMouseClicked(0))sMsMouse.store(MS_CLICK_ROW+at,std::memory_order_release);
 }
 const ModPadHint letters[]={{MP_DPAD,es?"Mover":"Move"},{MP_CROSS,es?"Escribir":"Type"},{MP_SQUARE,es?"Borrar":"Rub out"},{MP_START,es?"Elegir el marcado":"Take the marked one"},{MP_TRIANGLE,es?"Cerrar":"Close"}};
 const ModPadHint list[]={{MP_UD,es?"Mover":"Move"},{MP_CROSS,es?"Elegir":"Choose"},{MP_L1R1,es?"Página":"Page"},{MP_SQUARE,es?"Letras":"Letters"},{MP_TRIANGLE,es?"Cerrar":"Close"}};
 mod_pad_hints(d,ImVec2(edge,sz.y-33*k),sz.x-edge*2,k,v.find_list?list:letters,5);
}
static void ms_teams_page(const MsView &v,ImDrawList *d,ImFont *font,ImVec2 sz,float k,bool es){
 const ImU32 white=IM_COL32(249,241,230,255),gold=IM_COL32(255,209,83,255),pink=IM_COL32(234,119,177,255);
 const float edge=40*k,w=sz.x-edge*2,rowH=74*k,top=116*k;char line[200];
 auto text=[&](const char*s,float x,float y,float fs,ImU32 c,float fit){fs*=k;float tw=font->CalcTextSizeA(fs,10000,0,s).x;if(tw>fit&&tw>0)fs*=fit/tw;d->AddText(font,fs,ImVec2(x,y),c,s);};
 d->AddRectFilled(ImVec2(0,0),sz,IM_COL32(20,12,28,248));
 text(es?"EQUIPOS GUARDADOS":"SAVED TEAMS",edge,26*k,28,gold,w);
 snprintf(line,sizeof(line),es?"Para el equipo %d   ·   %d de %d guardados":"For team %d   ·   %d of %d saved",v.team_side+1,v.team_saved,MS_TEAMS);
 text(line,edge,64*k,16,white,w);
 d->AddLine(ImVec2(edge,100*k),ImVec2(sz.x-edge,100*k),gold,1.3f*k);
 const int first=v.team_cursor/7*7;
 for(int i=0;i<7&&first+i<=v.team_saved;i++){
  const int at=first+i;const float y=top+i*rowH;const ImVec2 a(edge,y),b(edge+w,y+rowH-8*k);const bool sel=at==v.team_cursor;
  d->AddRectFilled(a,b,sel?IM_COL32(135,73,76,235):IM_COL32(62,33,62,225),7*k);
  if(sel)d->AddRect(a,b,gold,7*k,0,2*k);
  if(!v.team_naming&&ImGui::IsMouseHoveringRect(a,b)&&ImGui::IsMouseClicked(0))sMsMouse.store(MS_CLICK_ROW+at,std::memory_order_release);
  if(at==0){
   if(v.team_filled)snprintf(line,sizeof(line),es?"+  Guardar el equipo %d de ahora (%d)":"+  Save team %d as it is (%d)",v.team_side+1,v.team_filled);
   else snprintf(line,sizeof(line),"%s",es?"+  Elige antes algún luchador para poder guardarlo":"+  Choose some fighter first to save the team");
   text(line,edge+16*k,y+22*k,21,v.team_filled?white:IM_COL32(170,150,175,255),w-32*k);continue;
  }
  const MsTeam &t=v.teams[at-1];const float nameW=w*.36f,s=SDL_min(rowH-18*k,(w-nameW-30*k)/MS_UI_MAX-5*k);
  if(v.team_sure&&sel)text(es?"¿Borrarlo? SELECT otra vez":"Delete it? SELECT again",edge+16*k,y+22*k,19,pink,nameW-20*k);
  else{text(t.name,edge+16*k,y+12*k,21,white,nameW-20*k);snprintf(line,sizeof(line),t.n==1?(es?"%d luchador":"%d fighter"):(es?"%d luchadores":"%d fighters"),t.n);text(line,edge+16*k,y+39*k,14,gold,nameW-20*k);}
  for(int j=0;j<t.n&&j<MS_UI_MAX;j++)ms_finder_chip(d,t.chara[j],t.costume[j],edge+nameW+j*(s+5*k),y+(rowH-8*k-s)*.5f,s);
 }
 if(v.error){const char *why=v.error==5?(es?"No caben más equipos: borra alguno.":"No room for more teams: delete one."):v.error==6?(es?"Ese equipo está vacío.":"That team is empty."):v.error==7?(es?"Ninguno de esos luchadores se puede usar aquí.":"None of those fighters can be used here."):(es?"No se pudo guardar el archivo.":"The file could not be saved.");text(why,edge,sz.y-62*k,17,pink,w);}
 if(v.team_naming&&v.team_cursor>0){
  const float bw=SDL_min(620*k,sz.x-60*k),x=(sz.x-bw)*.5f,y=250*k;
  d->AddRectFilled(ImVec2(0,0),sz,IM_COL32(0,0,0,150));
  d->AddRectFilled(ImVec2(x,y),ImVec2(x+bw,y+190*k),IM_COL32(32,20,43,255),8*k);d->AddRect(ImVec2(x,y),ImVec2(x+bw,y+190*k),gold,8*k);
  snprintf(line,sizeof(line),"%s%s",v.teams[v.team_cursor-1].name,(SDL_GetTicks()/450)&1?"_":"");
  text(es?"Nombre del equipo":"Team name",x+20*k,y+12*k,15,gold,bw-40*k);text(line,x+20*k,y+34*k,24,white,bw-40*k);
  ms_finder_keys(v,d,font,x+20*k,y+78*k,bw-40*k,k,true,false);
  const ModPadHint h[]={{MP_CROSS,es?"Escribir":"Type"},{MP_SQUARE,es?"Borrar":"Rub out"},{MP_START,es?"Guardar":"Save"},{MP_TRIANGLE,es?"Dejarlo como estaba":"Leave as it was"}};
  mod_pad_hints(d,ImVec2(edge,sz.y-30*k),w,k,h,4);return;
 }
 const ModPadHint h[]={{MP_CROSS,v.team_cursor?(es?"Usar":"Use"):(es?"Guardar":"Save")},{MP_L1R1,es?"Otro equipo":"Other side"},{MP_TRIANGLE,es?"Cerrar":"Close"},{MP_SQUARE,es?"Cambiar nombre":"Rename"},{MP_SELECT,es?"Borrar":"Delete"}};
 mod_pad_hints(d,ImVec2(edge,sz.y-30*k),w,k,h,v.team_cursor?5:3);
}
