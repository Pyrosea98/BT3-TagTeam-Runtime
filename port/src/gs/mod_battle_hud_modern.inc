/* Round 169: the "Modern" battle HUD (mod_hud_style 6): each view has its own fighter's gauges in its left corner and
   the target's in its right one, along a gentle curve that thins toward the middle: a health bar over the next one's
   colour with a pip for each reserve, a ki cell per bar, max power over them in blue and then as its time in gold, and
   the blast stocks. Under them what this game adds: the forms' wear, Kaioken, the mechanics, a fusion's time, and a
   small row for every other fighter of each side. The layout follows PRODIGYBT3's Tenkaichi3-PAL-Online "Modern HUD"
   (AGPL-3.0), itself after the BT4decomp port's; this is its own drawing, for any number of fighters and views. */
struct MmSide {bool right;ImVec2 o;float u;ImVec2 at(float x,float y)const{return ImVec2(right?o.x-x*u:o.x+x*u,o.y+y*u);}};
static float mm_curve(float x){return 20+.000105f*(x-150)*(x-150);}
static void mm_quad(ImDrawList *d,ImVec2 a,ImVec2 b,ImVec2 c,ImVec2 e,ImU32 ca,ImU32 cb,ImU32 cc,ImU32 ce){
 const ImVec2 uv=ImGui::GetFontTexUvWhitePixel();d->PrimReserve(6,4);const ImDrawIdx n=(ImDrawIdx)d->_VtxCurrentIdx;
 d->PrimWriteIdx(n);d->PrimWriteIdx((ImDrawIdx)(n+1));d->PrimWriteIdx((ImDrawIdx)(n+2));d->PrimWriteIdx(n);d->PrimWriteIdx((ImDrawIdx)(n+2));d->PrimWriteIdx((ImDrawIdx)(n+3));
 d->PrimWriteVtx(a,uv,ca);d->PrimWriteVtx(b,uv,cb);d->PrimWriteVtx(c,uv,cc);d->PrimWriteVtx(e,uv,ce);
}
/* a strip of the curve from x0 to x1, its top `off` under it, th0 to th1 thick, slanted by `cut`; `line`: its outline */
static void mm_strip(ImDrawList *d,const MmSide &s,float x0,float x1,float off,float th0,float th1,float cut,ImU32 top,ImU32 bottom,ImU32 line=0,float lw=1){
 int n=(int)ceilf((x1-x0)/22);n=n<1?1:n>24?24:n;ImVec2 p[50];
 for(int i=0;i<=n;i++){const float t=(float)i/n,xb=x0+(x1-x0)*t,xt=xb+cut,th=th0+(th1-th0)*t;p[i]=s.at(xt,mm_curve(xt)+off);p[2*n+1-i]=s.at(xb,mm_curve(xb)+off+th);}
 for(int i=0;i<n;i++)mm_quad(d,p[i],p[i+1],p[2*n-i],p[2*n+1-i],top,top,bottom,bottom);
 if(line)d->AddPolyline(p,2*n+2,line,ImDrawFlags_Closed,fmaxf(1.f,lw*s.u));
}
static ImU32 mm_shade(ImU32 c,float k){int r=(int)((c&255)*k),g=(int)((c>>8&255)*k),b=(int)((c>>16&255)*k);r=r>255?255:r;g=g>255?255:g;b=b>255?255:b;return IM_COL32(r,g,b,c>>24);}
static ImU32 mm_light(ImU32 c,float t){int r=c&255,g=c>>8&255,b=c>>16&255;return IM_COL32((int)(r+(255-r)*t),(int)(g+(255-g)*t),(int)(b+(255-b)*t),c>>24);}
static void mm_face(ImDrawList *d,const MmSide &s,const FpActor &a,float x,float y,float r,ImU32 rim,float w){
 const ImVec2 c=s.at(x,y);const float q=r*s.u;bool stock=false;
 d->AddCircleFilled(c,q,IM_COL32(12,20,40,(int)(215*sMhConfig.background)),40);
 if(SDL_GPUTexture *tex=sMhConfig.portraits?mh_portrait(a.chara,a.costume,&stock):nullptr){
  ImVec2 a0=stock?ImVec2(8.f/64,3.f/64):ImVec2(0,0),b0=stock?ImVec2(45.f/64,40.f/64):ImVec2(1,1);if(s.right){const float t=a0.x;a0.x=b0.x;b0.x=t;}
  const float g=q*.94f;d->AddImageRounded(ImTextureRef((ImTextureID)(intptr_t)tex),ImVec2(c.x-g,c.y-g),ImVec2(c.x+g,c.y+g),a0,b0,a.hp>0?IM_COL32_WHITE:IM_COL32(95,95,105,220),g);
 }
 d->AddCircle(c,q,IM_COL32(0,0,0,225),40,(w+2.5f)*s.u);d->AddCircle(c,q,rim,40,w*s.u);
}
static void mm_text(ImDrawList *d,const MmSide &s,float x,float y,float size,ImU32 col,const char *text,float maxW){
 ImVec2 p=s.at(x,y);size*=s.u;maxW*=s.u;
 if(s.right){ImFont *f=sModBodyFont?sModBodyFont:ImGui::GetFont();float w=f->CalcTextSizeA(size,10000,0,text).x;if(w>maxW)w=maxW;p.x-=w;}
 mh_text(d,p,size,col,text,false,maxW);
}
/* What stands over a fighter's head in the other styles, under the gauges here. Returns where it ends (units). */
static float mm_status(ImDrawList *d,const MmSide &s,const FpActor &a,float y,float t,bool effects,int actor){
 const bool rv=a.reviveProgress>0||a.reviveInsufficient||a.reviveRecovering,kk=a.kaioken>1||(a.kaiokenLock>0&&a.kaiokenTop>0),wear=a.wearBar>=0&&!mh_frame(a).host,help=a.assistKind&&(a.assistState||a.assistHelpers||a.assistMove[0]);
 if(!rv&&!kk&&!a.speedKind&&a.wearBar<0&&!a.mechKind&&!a.fusionAccept&&!help&&!a.restKind)return y;
 const float k=1.75f*s.u,r=17*k,over=(rv?16:0)+(a.fusionAccept?16:0)+(a.mechKind?(kk?20:0)+(a.wearBar>=0?(wear?20:4):0)+(a.speedKind?14:0)+12:(a.speedKind||wear)?(kk?20:0)+(a.speedKind&&wear?12:0):0);
 const ImVec2 base=s.at(400,y+6);const ImVec2 c(base.x,base.y+over*k+r+28*k);
 mh_status(d,a,c,r,k,base.y+(over+(kk?25:wear||a.speedKind||a.mechKind?18:0))*k,t,effects,actor);
 return y+6+(over+(kk?26:19)+(help?10:0))*1.75f;
}
static void mm_side(ImDrawList *d,const MmSide &s,const FpState &st,int q,int who,bool names,float t,bool effects){
 const FpActor &a=st.actor[who];const HtState &trail=sMhTrail[who];const int layers=a.hp>0?(a.hp-1)/10000:0,bars=a.hpMax>0?(a.hpMax+9999)/10000:1;
 const float X0=206,X1=606,part=a.hp>0?((a.hp-1)%10000+1)/10000.f:0,hi=mh_clamp((trail.high*a.hpMax-layers*10000.f)/10000.f),lo=mh_clamp((trail.low*a.hpMax-layers*10000.f)/10000.f);
 const ImU32 dark=IM_COL32(6,14,34,(int)(222*sMhConfig.background)),line=IM_COL32(0,0,0,225),gold=IM_COL32(236,205,130,255);char text[64];
 const bool hurt=trail.notice>0&&trail.delta<0;
 /* the reserves, one pip a bar */
 {const int n=bars-1>39?39:bars-1;const float step=n>0?fminf(24,384.f/n):24,w=step*.76f;
  for(int i=0;i<n;i++){const float x=214+i*step;const bool on=i<layers;const ImU32 c=on?mh_health(i):dark;mm_strip(d,s,x,x+w,2,10,10,3,on?mm_light(c,.45f):c,c,line,1);}}
 /* health: the next bar's colour under it, the damage just taken in red, what came back in green */
 {auto th=[&](float x){return 18-7*(x-X0)/(X1-X0);};auto fill=[&](float a0,float b0,ImU32 c,ImU32 e){const float x0=X0+(X1-X0)*a0,x1=X0+(X1-X0)*b0;if(x1-x0>.8f)mm_strip(d,s,x0,x1,18,th(x0),th(x1),8,c,e);};
  mm_strip(d,s,X0-3,X1+3,15,24,17,10,dark,dark,hurt?IM_COL32(255,120,100,255):line,1.4f);
  if(layers>0){const ImU32 c=mm_shade(mh_health(layers-1),.5f);fill(0,1,c,mm_shade(c,.8f));}
  if(hi>part)fill(part,hi,IM_COL32(238,48,40,250),IM_COL32(190,20,24,250));
  {const ImU32 c=mh_health(layers,255);fill(0,part,mm_light(c,.42f),mm_shade(c,.86f));}
  if(lo<part)fill(lo,part,IM_COL32(190,255,205,250),IM_COL32(90,235,130,250));
  if(part>.01f)mm_strip(d,s,X0+5,X0+5+(X1-X0-1)*part,18.5f,5,3.5f,3,IM_COL32(255,255,255,115),IM_COL32(255,255,255,40));
  if(hurt&&part>.01f&&effects){const float x=X0+(X1-X0)*part;const ImVec2 c=s.at(x+4,mm_curve(x)+25);d->AddLine(ImVec2(c.x-15*s.u,c.y),ImVec2(c.x+15*s.u,c.y),IM_COL32(255,255,255,235),2*s.u);d->AddLine(ImVec2(c.x,c.y-13*s.u),ImVec2(c.x,c.y+13*s.u),IM_COL32(255,255,255,235),2*s.u);d->AddCircleFilled(c,6*s.u,IM_COL32(255,240,220,235),12);}
 }
 /* ki, a cell a bar; max power fills them in blue, then its time runs down in gold */
 {int n=a.kiMax>0?(a.kiMax+19999)/20000:5;n=n<1?1:n>12?12:n;const float step=fminf(72,410.f/n),w=step-4,ki=a.ki/20000.f,mp=mh_clamp(a.maxPower/30000.f)*n,p=.85f+.15f*sinf(t*(a.poweredUp?5:12));
  for(int i=0;i<n;i++){const float x=196+i*step,on=mh_clamp(a.poweredUp?mp-i:ki-i),up=a.poweredUp?0:mh_clamp(mp-i);const bool full=on>.999f;
   mm_strip(d,s,x,x+w,46,14,14,6,dark,dark,full?(a.poweredUp?IM_COL32(255,240,170,235):IM_COL32(255,226,110,200)):line,1.4f);
   if(on>.01f)mm_strip(d,s,x+2.5f,x+2.5f+(w-5)*on,48.5f,9,9,4,a.poweredUp?mm_shade(IM_COL32(255,252,190,255),p):IM_COL32(255,232,110,255),a.poweredUp?mm_shade(IM_COL32(255,190,40,255),p):IM_COL32(240,160,20,255));
   if(up>.01f)mm_strip(d,s,x+2.5f,x+2.5f+(w-5)*up,48.5f,9,9,4,mm_shade(IM_COL32(150,222,255,255),p),mm_shade(IM_COL32(40,120,255,255),p));}
 }
 /* the fighter, the next stock round it, and how many there are */
 {const ImU32 rim=a.poweredUp?IM_COL32(255,216,80,255):gold;mm_face(d,s,a,100,96,76,rim,3);const ImVec2 c=s.at(100,96);const int stocks=a.blast/100000,most=a.blastMax/100000;const float next=stocks<most?(a.blast%100000)/100000.f:1;
  const float pi=3.14159265f,q=85*s.u;mh_arc(d,c,q,0,2*pi,IM_COL32(8,18,40,190),6*s.u);if(next>.01f)mh_arc(d,c,q,-pi*.5f,-pi*.5f+2*pi*next,stocks>=most&&most>0?IM_COL32(170,240,255,255):IM_COL32(80,180,255,255),4.5f*s.u);
  if(effects&&a.poweredUp)mh_arc(d,c,q+5*s.u,t*2,t*2+pi*.8f,IM_COL32(255,226,110,220),2.4f*s.u);
  const ImVec2 b=s.at(152,158);d->AddCircleFilled(b,25*s.u,IM_COL32(8,20,48,240),28);d->AddCircle(b,25*s.u,IM_COL32(120,205,255,255),28,2.4f*s.u);snprintf(text,sizeof(text),"%d",stocks);mh_text(d,ImVec2(b.x,b.y-17*s.u),34*s.u,IM_COL32(235,248,255,255),text,true);
  if(a.player>0){snprintf(text,sizeof(text),"P%d",a.player);const ImVec2 p=s.at(38,150);mh_text(d,p,22*s.u,IM_COL32(255,226,150,255),text,true);}
 }
 bulmaMarked(d,who,s.at(40,36),18*s.u);
 float y=mm_curve(300)+66;
 if(names){mm_text(d,s,200,y,23,IM_COL32(240,247,255,255),a.name,330);y+=27;}
 if(a.fusionSeconds>0&&sMhConfig.timer){snprintf(text,sizeof(text),sMhConfig.es?"Fusión %d:%02d":"Fusion %d:%02d",a.fusionSeconds/60,a.fusionSeconds%60);mm_text(d,s,200,y,22,a.fusionProgress<200?IM_COL32(255,112,80,255):IM_COL32(255,215,104,255),text,220);y+=26;}
 if(a.fusionMove>=0&&sMhConfig.owner){if(a.fusionMove!=a.fusionAttack)snprintf(text,sizeof(text),sMhConfig.es?"Mover P%d / Atacar P%d":"Move P%d / Attack P%d",a.fusionMove+1,a.fusionAttack+1);else snprintf(text,sizeof(text),"P%d",a.fusionAttack+1);
  if(sMhConfig.countdown&&sMhConfig.controls!=4&&sMhConfig.controls!=5){const size_t n=strlen(text);snprintf(text+n,sizeof(text)-n,"  %ds",a.fusionSwap);}mm_text(d,s,200,y,20,IM_COL32(101,218,255,255),text,330);y+=24;}
 y=mm_status(d,s,a,y,t,effects,who);
 /* the others of its side */
 {const int team=st.view[q].me>=0?st.actor[st.view[q].me].team:a.team;float ry=fmaxf(y+30,212);int n=0,more=0;
  for(int i=0;i<st.actorCount&&i<FP_ACTORS;i++){const FpActor &o=st.actor[i];if(i==who||!o.present||(s.right?o.team==team:o.team!=team)||(s.right&&i==st.view[q].me))continue;
   if(n>=7){more++;continue;}n++;
   const float hp=o.hpMax>0?mh_clamp((float)o.hp/o.hpMax):0,ki=o.kiMax>0?mh_clamp((float)o.ki/o.kiMax):0;const ImU32 c=hp<.3f?IM_COL32(245,60,45,255):hp<.6f?IM_COL32(245,200,60,255):IM_COL32(80,225,110,255);
   auto bar=[&](float x0,float x1,float yy,float h,ImU32 l,ImU32 m){const float g=h*.4f;mm_quad(d,s.at(x0+g,yy),s.at(x1+g,yy),s.at(x1,yy+h),s.at(x0,yy+h),l,l,m,m);};
   bar(48,186,ry-9,13,dark,dark);if(hp>0)bar(50,50+134*hp,ry-7,9,mm_light(c,.4f),c);bar(48,150,ry+7,7,dark,dark);if(ki>0)bar(50,50+98*ki,ry+8.5f,4,IM_COL32(255,226,110,255),IM_COL32(240,165,30,255));
   mm_face(d,s,o,30,ry,19,o.poweredUp?IM_COL32(255,216,80,255):IM_COL32(190,200,220,255),1.8f);bulmaMarked(d,i,s.at(196,ry),9*s.u);
   if(o.fusionAccept){const ImVec2 b=s.at(206,ry);d->AddCircleFilled(b,14*s.u,IM_COL32(12,22,38,220),20);d->AddCircle(b,14*s.u,IM_COL32(255,218,120,245),20,1.6f*s.u);mh_text(d,ImVec2(b.x,b.y-7*s.u),14*s.u,IM_COL32(255,240,195,255),"R3",true);}
   ry+=46;}
  if(more){snprintf(text,sizeof(text),"+%d",more);mm_text(d,s,22,ry-14,22,IM_COL32(230,240,255,255),text,80);}
 }
}
static void mm_view(ImDrawList *d,const FpState &st,int q,ImVec2 lo,ImVec2 hi,bool names,float scale,float t,bool effects){
 const FpView &v=st.view[q];const float u=fminf((hi.y-lo.y)/940*1.25f*scale*(st.viewCount>2?1.15f:1),(hi.x-lo.x)/1330);
 const MmSide l={false,ImVec2(lo.x+8*u,lo.y+6*u),u},r={true,ImVec2(hi.x-8*u,lo.y+6*u),u};
 if(v.me>=0&&v.me<st.actorCount&&st.actor[v.me].present)mm_side(d,l,st,q,v.me,names,t,effects);
 if(v.target>=0&&v.target<st.actorCount&&v.target!=v.me&&st.actor[v.target].present)mm_side(d,r,st,q,v.target,names,t,effects);
}
