extern "C" int bed6127(int);
extern "C" int progress6127();
#include "imgui.h"
#include "imgui_internal.h"
#include <cmath>
#include <cstdio>
#include <cstring>
extern "C" int counter706(),Battle_GetStage(),after706(),__real_DFPlanetFrame();
extern "C" void MapBgm_PlayEx(int,int,int),MapBgm_SetVolume(int);
extern "C" void __real__ZN5ImGui19RegisterUserTextureEP13ImTextureData(ImTextureData*);
static float sat702(float x){return x<0?0:x>1?1:x;}
static float hash702(int x,int y){
 unsigned z=unsigned(x)*73856093u^unsigned(y)*19349663u;
 return float((z^(z>>13))*1274126177u)/4294967296.f;
}
static float noise702(float x,float y){
 int i=int(floorf(x)),j=int(floorf(y));x-=i;y-=j;
 x=x*x*(3-2*x);y=y*y*(3-2*y);
 return (hash702(i,j)*(1-x)+hash702(i+1,j)*x)*(1-y)+(hash702(i,j+1)*(1-x)+hash702(i+1,j+1)*x)*y;
}
struct C702{
 float r,g,b;
 C702 operator+(C702 a)const{return {r+a.r,g+a.g,b+a.b};}
 C702 operator*(float a)const{return {r*a,g*a,b*a};}
};
static C702 mixO(C702 a,C702 b,float t){t=sat702(t);return a*(1-t)+b*t;}
static ImTextureData *sheet;
static int tick,last=-1,amb;
static unsigned char origin[512*288*4];
static float bell(float d){return 1.f/(1+d*d);}
static float smooth(float x){x=sat702(x);return x*x*(3-2*x);}
static void surface(int k){
 float t=k/63.f;
 float hit=smooth((k-10)/6.f),fade=1-smooth((k-19)/14.f);
 float flight=smooth((k-26)/34.f),flash=hit*fade;
 float escape=smooth((k-25)/5.f)*(1-smooth((k-55)/7.f));
 float px=247+205*flight,py=125-140*flight;
 int w=Battle_GetStage()==2||Battle_GetStage()==3?3:15;
 for(int y=0;y<288;y++)for(int x=0;x<512;x++){
  unsigned char *p=sheet->Pixels+4*((k/8*288+y)*4096+k%8*512+x);
  auto b=origin+4*(y*512+x);
  float X=(x-202.f)/74,Y=(y-180.f)/74,q=X*X+Y*Y;
  float rad=sqrtf(q);
  C702 c={b[0]/255.f,b[1]/255.f,b[2]/255.f};
  if(k>=14){
   C702 burnt={.006f,.004f,.019f};
   if(q<1.08f){
    float z=sqrtf(fmaxf(0,1-q)),u=atan2f(X,z)+.03f,v=asinf(fmaxf(-1,fminf(Y,1.f)));
    float a=noise702(5*u+w,6*v),d=noise702(14*u,13*v+2*a),n=.62f*a+.27f*d+.11f*noise702(42*u,42*v);
    float hot=sat702(1-fabsf(n-(w==3?.56f:.45f))*(w==3?13:24));
    float light=.14f+.86f*sat702(.65f*z+.46f*X-.62f*Y);
    float wave=.87f+.12f*sinf(k*.29f+X*8+Y*6);
    C702 lava=(w==3?C702{.36f,.055f,.02f}:C702{.075f,.125f,.19f})*(.45f+d)+C702{1,.21f,.015f}*(hot*1.6f*wave);
    lava=lava*(light+.4f)+C702{1,.65f,.06f}*(hot*hot*wave);
    burnt=mixO(burnt,lava,sat702((1.03f-q)*30));
   }
   burnt=burnt+C702{1,.19f,.04f}*(.46f*bell((rad-1)*13)+.10f*bell((rad-1)*3));
   c=mixO(c,burnt,smooth((k-14)/7.f));
  }
  if(k<20&&q<1){
   float dx=X-.52f,dy=Y+.43f;
   float r=sqrtf(dx*dx+dy*dy),spread=.028f+k*k*.0036f;
   float local=bell(r/spread)*smooth((k+1)/7.f);
   c=c+C702{1,.09f,1}*(local*1.7f)+C702{1,.89f,1}*(local*local*1.8f);
  }
  float shock=bell((rad-1-(k-14)*.109f)*23);
  c=c+C702{.82f,.09f,1}*(flash*(.69f+shock))+C702{1,.88f,1}*(flash*3*bell(rad*.91f));
  if(false){
   float dx=x-px,dy=y-py;
   float dot=2.5f*bell(dx/3)*bell(dy/3)+.94f*bell(dx/19)*bell(dy/1.1f)+.8f*bell(dy/13)*bell(dx/1.2f);
   float tail=smooth(flight*8)*bell((dy+.683f*dx)/1.5f)*bell(dx/30)*(dx<0);
   c=c+C702{.52f,.75f,1}*(escape*(dot+tail+bell(dx/9)*bell(dy/9)));
  }
  p[0]=sat702(c.r)*255;p[1]=sat702(c.g)*255;p[2]=sat702(c.b)*255;p[3]=255;
 }
}
static int kaio;
static C702 vista[288][512];
static float density[288][512];
static void cumulus(int k,int layer){
 memset(density,0,sizeof density);
 for(int i=0;i<35;i++){
  float a=hash702(i,layer+3), b=hash702(i+71,layer);
  float x0=-90+i*21+14*a,y0=layer?222+62*b:139+35*b;
  float dx=x0-201,dy=y0-145,dist=hypotf(dx,dy)+1;
  float t=sat702((k-2-dist/10)/50);
  float f=1-(1-t)*(1-t)*(1-t);
  float span=(layer?43:20)*(1+.52f*a)*(1-.27f*f);
  for(int j=0;j<19;j++){
   float r=span*(j?.21f+.33f*hash702(i+j,layer):.72f);
   float cx=x0+(layer?73:86)*f*dx/dist+span*(hash702(j,i)*2-1)*(1+.49f*f)+(layer?1.44f:-.15f)*(k-32);
   float cy=y0+f*(layer?23:42)*dy/dist+span*(hash702(j+73,i)-.54f);
   for(int y=ImMax(1,int(cy-r));y<=ImMin(286,int(cy+r));y++)
    for(int x=ImMax(1,int(cx-r));x<=ImMin(510,int(cx+r));x++){
     float h=(r*r-(x-cx)*(x-cx)-1.54f*(y-cy)*(y-cy))/r;
     if(h>0){float prev=density[y][x],blend=fmaxf(0,1-fabsf(prev-h)/4);density[y][x]=fmaxf(prev,h)+blend*blend;}
    }
  }
 }
 for(int y=1;y<287;y++)for(int x=1;x<511;x++){
  float h=density[y][x];if(h<=0)continue;
  float lit=sat702(.50f+.15f*(density[y+1][x]-density[y-1][x])+.085f*(density[y][x+1]-density[y][x-1]));
  C702 c=mixO({.85f,.44f,.135f},{1,.8f,.34f},sat702(lit*1.57f));
  c=mixO(c,{1,.975f,.71f},sat702((lit-.39f)*1.82f));
  c=mixO(c,{1,.86f,.66f},layer?.035f:.28f);
  vista[y][x]=mixO(vista[y][x],c,sat702(h*.64f));
 }
}
static void horizon(int k,float cx,float cy){
 float t=k/63.f;
 for(int y=0;y<288;y++)for(int x=0;x<512;x++){
  float h=sat702(y/164.f);
  C702 c=mixO({.25f,.21f,.64f},{1,.63f,.68f},h);
  c=mixO(c,{1,.85f,.51f},smooth((h-.62f)*3));
  vista[y][x]=c;
 }
 cumulus(k,0);
 for(int i=0;i<1100;i++){
  float u=i/1100.f,z=1/(1-.79f*u);
  float px=cx+z*(34+43*u+27*sinf(12*u))-(t-.5f)*z*17;
  float py=cy+z*(2+35*u+6*sinf(8*u));
  float w=4*z;
  for(int y=ImMax(0,int(py-w));y<=ImMin(287,int(py+w));y++)
   for(int x=ImMax(0,int(px-w));x<=ImMin(511,int(px+w));x++){
    float a=(x-px)/w,b=(y-py)/w;
    float r=a*a+b*b*7;
    if(r>1&&(b<0||a*a+4*(b-.39f)*(b-.39f)>1))continue;
    C702 c=r>1?C702{.44f,.15f,.23f}:r>.66f?C702{.93f,.46f,.2f}:C702{.95f,.81f,.69f};
    if(r<=1){
      float joint=sat702((.18f-fabsf(i%30/30.f-.5f)) *11.f);
      c=mixO(c,{.59f,.58f,.69f},.26f);
      c=c*(1.f-joint*.36f);
    }else{
      float tile=sat702(1.f-fabsf(i%25-12)*.12f);
      c=c*(.91f+.39f*tile);
    }if(r>1)c=c*(.70f+.30f*sat702(1-b));
    vista[y][x]=mixO(c,{1,.82f,.62f},.53f*(1-u));
   }
 }
 cumulus(k,1);
}


static void sky(int k){
 auto img=sheet->Pixels+4*((k/8*288)*4096+k%8*512);
 float t=k/63.f,zoom=.56f-.18f*smooth(t),angle=.23f*(t-.5f);float cx=195-13*t,cy=138+7*t;horizon(k,cx,cy);
 int branch=kaio/1000;
 C702 glow=branch==702?C702{1,.65f,.07f}:(branch==705||branch==704)?C702{.8f,.07f,1}:C702{.14f,.55f,1};
 for(int y=0;y<288;y++)for(int x=0;x<512;x++){
  auto p=img+4*(4096*y+x);
  float a=(x-cx)/zoom+199,b=(y-cy)/zoom+164;
  float X=(a-199)/72,Y=(b-164)/72,q=X*X+Y*Y;
  float z=sqrtf(fmaxf(0,1-q));
  float clouds=0;
  float rim=smooth(z*3)*(1-clouds);
  float turn=.34f*(t-.46f);
  float u=a+72*rim*(X*(cosf(turn)-1)+z*sinf(turn));
  float v=b-5*rim*z*(t-.46f);
  int ix=int(fmaxf(0,fminf(510,u))),iy=int(fmaxf(0,fminf(286,v)));
  auto read=[](int x,int y){auto q=origin+4*(512*y+x);return C702{q[0]/255.f,q[1]/255.f,q[2]/255.f};};
  C702 c=mixO(mixO(read(ix,iy),read(ix+1,iy),u-ix),mixO(read(ix,iy+1),read(ix+1,iy+1),u-ix),v-iy);
  if(q<1){
   float key=sat702(.66f*z-.46f*X-.62f*Y);
   float incidence=sat702(.78f*X-.26f*Y+.51f*z);
   float halo=(1-z)*(1-z);
   float U=(u-199)/72,V=(v-164)/72;
   float Z=sqrtf(fmaxf(0,1-U*U-V*V));
   float lane=fabsf(.79f*U+.57f*V+.21f*Z);
   float light=sat702(.12f+.74f*z-.48f*X-.66f*Y);
   float freckles=noise702(U*58,V*64+Z*9);
   float field=noise702(U*9+Z*3,V*10)*.69f+freckles*.19f+noise702(U*21,V*25)*.12f;
   float band=smooth((light-.26f)*8);
   C702 turf=mixO({.039f,.19f,.16f},{.18f,.48f,.135f},light*.5f+band*.5f);
   turf=mixO(turf,{.66f,.86f,.16f},sat702((light-.44f)*1.6f+.29f*(field-.5f)));
   turf=turf*(.76f+.46f*field+.11f*freckles);
   float arc=atan2f(.57f*U-.79f*V,Z);
   float joins=smooth(1-fabsf(sinf(arc*31))/.28f);
   float edges=smooth((lane-.067f)*130);
   C702 road=mixO({.33f,.33f,.38f},{.85f,.8f,.65f},edges);
   road=road*((.57f+.52f*light)*(.95f+freckles*.1f-joins*edges*.44f));
   road=mixO(road,{.98f,.91f,.61f},smooth((.01f-lane)*160)*smooth(sinf(arc*38)*4));
   C702 ground=mixO(turf,road,smooth((.101f-lane)*115));
   ground=ground*(1-.44f*bell((lane-.1f)/.012f));
   float house=smooth((15-fabsf((u-231)*.87f+(v-130)*.49f))*.65f)*smooth((16-fabsf((v-130)*.87f-(u-231)*.49f))*.6f);
   float prop=sat702(house+smooth((8-hypotf(u-219,v-160))*.65f)+smooth((11-hypotf(u-162,v-195))*.6f));
   ground=ground*(1-.55f*bell((u-233)/13)*bell((v-144)/6)-.42f*bell((u-220)/6)*bell((v-163)/3));
   C702 shade=mixO(ground,c*(.76f+.34f*key),prop);
   shade=mixO(shade,{.04f,.12f,.115f},smooth((q-.935f)*20));
   shade=shade+C702{.48f,.74f,.77f}*(halo*.18f);
   c=mixO(c,shade,(1-clouds)*smooth(10*z));
   c=c+glow*(incidence*incidence*.19f*smooth(t*10)*(1-smooth((t-.56f)*2.45f)));
  }
  if(q>=1)c=vista[y][x]; float dx=a-336,dy=b-113,along=.914f*dx-.406f*dy,d=.406f*dx+.914f*dy;
  float f=smooth((k-1)/6.f)*(1-smooth((k-38)/20.f)),w=10+sat702(along/260)*10;
  float envelope=f*smooth((k*93-50-along)/27)*smooth((along+10)/12);
  float core=smooth((w-fabsf(d))/3)*envelope;
   float rad=hypotf(dx,dy);
   float shock=bell((rad-5.7f*k)/6.f)*f*sat702(1-k/39.f);
   float reflected=bell(rad/82)*f*(.79f+.16f*sinf(k*1.3f));
   c=c+glow*(shock*.32f+reflected*.22f);
   c=c+glow*(envelope*.52f*bell((fabsf(d)-w-5-3*sinf(.06f*along+k*.7f))/1.9f));
  c=c+glow*(f*bell(sqrtf(dx*dx+dy*dy)/26)+envelope*bell(d/(w*1.55f)));
  c=mixO(c,{1,1,1},core);
  p[0]=255*sat702(c.r);p[1]=255*sat702(c.g);p[2]=255*sat702(c.b);p[3]=255;
 }
}
extern "C" void __wrap__ZN5ImGui19RegisterUserTextureEP13ImTextureData(ImTextureData* tex){
 int w=Battle_GetStage();
 int mode=__real_DFPlanetFrame();kaio=(w==42&&mode>=702000&&mode%1000==0)?mode:0;
 if((kaio||(counter706()&&mode==705000&&w!=42))&&tex&&tex->Pixels&&tex->Width==4096&&tex->Height==2304&&tex->BytesPerPixel==4&&w!=43&&w!=7){
  sheet=tex;tick=0;last=-1;amb=0;
  for(int y=0;y<288;y++)memcpy(origin+2048*y,tex->Pixels+y*16384,2048);
  return;
 }
 __real__ZN5ImGui19RegisterUserTextureEP13ImTextureData(tex);
}

namespace staged {
static int first,end;
static int world702(int stage){
 switch(stage){
 case 2:case 3:case 7:case 15:case 42:return stage;
 case 13:case 34:return 13;
 case 43:return 43;
 case 8:case 16:case 18:case 33:case 35:case 36:case 37:case 38:case 39:case 44:case 49:return -1;
 default:return stage>=0&&stage<=50?0:-1;
 }
}
static float sat702(float x){return x<0?0:x>1?1:x;}
static float hash702(int x,int y){
 unsigned z=unsigned(x)*73856093u^unsigned(y)*19349663u;
 return float((z^(z>>13))*1274126177u)/4294967296.f;
}
static float noise702(float x,float y){
 int i=int(floorf(x)),j=int(floorf(y));x-=i;y-=j;
 x=x*x*(3-2*x);y=y*y*(3-2*y);
 return (hash702(i,j)*(1-x)+hash702(i+1,j)*x)*(1-y)+(hash702(i,j+1)*(1-x)+hash702(i+1,j+1)*x)*y;
}
struct C702{
 float r,g,b;
 C702 operator+(C702 a)const{return {r+a.r,g+a.g,b+a.b};}
 C702 operator*(float a)const{return {r*a,g*a,b*a};}
};
static C702 mixO(C702 a,C702 b,float t){t=sat702(t);return a*(1-t)+b*t;}
static unsigned char artO[515*426*3];
static bool loadO(int w){
 FILE *f=std::fopen(w==42?"assets/dramatic/world42.rgb":"assets/dramatic/world43.rgb","rb");
 if(!f)return false;
 size_t n=(w==42?469*426:515*388)*3;
 bool ok=std::fread(artO,1,n,f)==n;std::fclose(f);return ok;
}
static C702 sampleO(int w,float x,float y){
 int a=w==42?469:515,b=w==42?426:388;
 int u=int(sat702(x/(a-1))*(a-1)),v=int(sat702(y/(b-1))*(b-1));
 const unsigned char *p=artO+3*(u+a*v);return {p[0]/255.f,p[1]/255.f,p[2]/255.f};
}
static C702 heavensO(int w,float x,float y,float X,float Y,float q,float t,C702 ray,int branch){
 float r=sqrtf(q),h=sat702(1.8f-r);
 C702 c;
 if(w==43){
  c=mixO({.89f,.065f,.57f},{1,.72f,.94f},h*.88f+.18f*noise702(X*2,Y*2));
  c=mixO(c,{1,1,.98f},sat702((1.4f-r)*2.8f));
  float z=sqrtf(fmaxf(0,1-q)),a=.54f*(t-.5f);
   float u=X+sat702(z*3)*(X*(cosf(a)-1)+z*sinf(a));
   C702 albedo=sampleO(w,261+u*154,198+Y*154);
   float lit=sat702(.65f*z-.4f*X-.55f*Y);
   float edge=(1-z)*(1-z);
   C702 shaded=albedo*(.39f+.69f*lit)+C702{.66f,.72f,1}*(edge*.65f);
   float litRay=sat702(.78f*X-.33f*Y+.45f*z);
   shaded=shaded+C702{.26f,.67f,1}*(litRay*litRay*sat702(t*13)*sat702((1-t)*3)*.61f);
   c=mixO(c,shaded,sat702((1.035f-r)*28));
 }else{

  float pulse=sat702((t-.06f)*4),wave=pulse*pulse*(3-2*pulse);
  float drift=22*t+13*wave;
  float xx=x+drift-16*wave*X,yy=y-8*wave;
  float n=noise702(.019f*xx,.043f*yy)+.37f*noise702(.044f*xx,.074f*yy)+.15f*noise702(.125f*xx,.18f*yy);
  float level=y+31*n+11*sinf(xx*.04f)-154+5*wave;
  c=mixO({.76f,.055f,.61f},{1,.69f,.95f},sat702(y/170+.15f*n));
  C702 cloud=mixO({1,.49f,.04f},{1,.98f,.56f},sat702(n*.94f));
  c=mixO(c,cloud,sat702(level*.18f));
  float u=(x-253)/(259.f+15*t);
  if(x>245){
   float center=205+u*23+(.25f+u)*29*sinf(u*13-1.8f)+7*sinf(u*28)-6*t+3*wave*sinf(u*12-9*t);
   float width=2.3f+u*u*16,off=(y-center)/width;
   if(fabsf(off)<1.3f){
    C702 path=mixO({.42f,.32f,.61f},{.96f,.94f,1},.75f+.2f*cosf(off*3.14f));
    if(fabsf(off)>.78f)path=off<0?C702{.91f,.19f,.15f}:C702{.56f,.08f,.14f};
    if(sinf(85*logf(1+u*3))>.94f)path=path*.72f;
    c=mixO(c,path,sat702((1.3f-fabsf(off))*6));
   }
  }
  float rim=sat702(1-fabsf(r-1)*4);
  c=c+C702{.24f,.18f,.075f}*rim;
  auto sphere=sampleO(w,248+X*179,233+Y*179);
  float tree=(sphere.g>sphere.r*1.06f&&sphere.g>sphere.b*1.12f&&r<1.28f)?1:0;
  c=mixO(c,sphere,fmaxf(tree,sat702((1.006f-r)*65)));

  float fx=x+48*t+16*wave*tanhf((206-x)*.02f);
  float fy=y+8*sinf(t*5+X)+13*wave;
  float billow=noise702(fx*.021f,fy*.040f)+.42f*noise702(.049f*fx,.07f*fy);
  float lift=14*sinf(fx*.031f)+7*sinf(fx*.081f)+8*sin(t*5);
  float front=sat702((fy-274+25*billow+lift+10*cosf(.066f*fx))*.14f);
  C702 puff=mixO({1,.56f,.055f},{1,1,.68f},sat702(.84f*billow+.32f-front*.29f));
  c=mixO(c,puff,front*.94f);
  c=mixO(c,{1,.84f,.18f},sat702((Y-.22f)*.28f));
 }
 float d=hypotf(X-.78f,Y+.36f)-fmaxf(0,t-.09f)*1.85f;
 float a=sat702(1-fabsf(d)*12)*sat702(t*7);
 c=c+C702{.15f,.2f,.2f}*a;
 if(q>1.048f){
  float b=sat702((ray.b-.10f)*1.24f);
  C702 glow=branch==702?C702{1,.61f,.04f}:branch==705?C702{.84f,.04f,.96f}:C702{.14f,.46f,1};
  c=mixO(c,glow,b);c=mixO(c,{1,1,1},sat702((ray.r-.18f)*1.5f));
 }
 return c;
}

static bool kaio42(unsigned char *img,int branch){
 FILE*file=std::fopen("assets/dramatic/kaio.rgb","rb");
 
 if(!file)return false;
 static unsigned char plane[288*512*3];
 C702 tint=branch==702?C702{1,.68f,.06f}:branch==705?C702{.84f,.04f,.96f}:C702{.14f,.54f,1};
 for(int k=first;k<end;k++){
  if(std::fread(plane,1,sizeof plane,file)!=sizeof plane){std::fclose(file);return false;}
  float f=sat702((k-1)/5.f)*sat702((59-k)/27.f);
  for(int y=0;y<288;y++)for(int x=0;x<512;x++){
   unsigned char*p=img+4*((k/8*288+y)*4096+k%8*512+x);
   unsigned char*s=plane+3*(y*512+x);
   C702 c={s[0]/255.f,s[1]/255.f,s[2]/255.f};
   float dx=x-267,dy=y-146,dist=sqrtf(dx*dx+dy*dy);
   float shine=sat702(1-dist/94)*f;
   c=c+tint*(.45f*shine*shine);
   float ring=sat702(1-fabsf(dist-(k-2)*7.1f)/3.4f);
   c=c+C702{.97f,.88f,.64f}*(ring*.33f*f);
   float mask=sat702(dx*.32f)*sat702((6+.62f*dx-fabsf(dy+.44f*dx))*.28f)*sat702((72-fabsf(dy+.44f*dx))*.07f);
   float core=sat702(1-fabsf(dy+.44f*dx)/9)*sat702((32-dx)/15)*sat702((dx+5)/6)*sat702((k-4)/5.f);c=mixO(c,mixO(tint,{1,1,1},.75f),core);float b=sat702((p[2]/255.f-.11f)*1.28f)*mask;
   c=mixO(c,tint,b);c=mixO(c,{1,1,1},sat702((p[0]/255.f-.17f)*1.58f)*mask);
   c=mixO(c,{1,1,.98f},sat702(1-dist/(8+11*f))*f);
   p[0]=sat702(c.r)*255;p[1]=sat702(c.g)*255;p[2]=sat702(c.b)*255;
  }
 }
 std::fclose(file);std::fprintf(stderr,"Kaio42 pressure front 64 frames branch %d\n",branch);return true;
}


static void globe702(unsigned char* img,int w,int branch){
 if(w==42&&kaio42(img,branch))return;
 bool art=(w==42||w==43)&&loadO(w);bool cell=branch==704||branch==705;
 bool lava=w==3||w==15, kai=w==7||w==43, small=w==42;
 C702 sky=w==2?C702{.1f,1,.68f}:lava?C702{1,.24f,.035f}:kai?C702{.9f,.48f,1}:w==13?C702{1,.52f,.24f}:C702{.35f,.79f,1};
 for(int k=first;k<end;k++){
  float t=k/63.f,cx=201.5f+4*t+cell,cy=181-5*t-cell,r=73-5*t-cell;
   if(w==43){float approach=(1-t)*(1-t);r+=40*approach;cx-=18*approach;cy-=25*approach;}
  for(int y=0;y<288;y++)for(int x=0;x<512;x++){
   unsigned char* p=img+4*((k/8*288+y)*4096+k%8*512+x);
   float X=(x-cx)/r,Y=(y-cy)/r,q=X*X+Y*Y;
   C702 c={p[0]/255.f,p[1]/255.f,p[2]/255.f};
   if(art){
   C702 ray=c;c=heavensO(w,x,y,X,Y,q,t,c,branch);
   float ax=x-cx-55,ay=y-cy+27,dist=hypotf(ax,ay);
   float front=sat702(1-fabsf(dist-t*320)/7)*sat702(1-t*1.8f);
   c=c+sky*(.26f*front+.29f*sat702(1-dist/98)*sat702(t*12)*sat702((1-t)*3));
   if(q>.83f&&ax>-10)c=mixO(c,ray,sat702((ray.b-.39f)*1.6f)*sat702((q-.83f)*4));
  }else if(w&&q<1.06f){
    float z=sqrtf(fmaxf(0,1-q)),u=atan2f(X,z)+.055f*t,v=asinf(fmaxf(-1,fminf(Y,1.f)));
    float a=noise702(5*u+w,6*v),b=noise702(14*u,13*v+2*a),n=.62f*a+.27f*b+.11f*noise702(42*u,42*v);
    float ocean=w==2||w==3?.56f:.45f;
    C702 surface=n>ocean?C702{.33f,.66f,.24f}:C702{.04f,.21f,.63f};
    if(w==2)surface=n>ocean?C702{.2f,.56f,.77f}:C702{.02f,.76f,.47f};
    if(kai)surface=n>.43f?C702{.61f,.86f,.28f}:C702{.46f,.27f,.78f};
    if(w==13)surface=n>.5f?C702{.96f,.58f,.19f}:C702{.56f,.17f,.08f};
    float light=.14f+.86f*sat702(.65f*z+.46f*X-.62f*Y);
    float d=hypotf(X-.78f,Y+.36f)-fmaxf(0,t-.09f)*1.85f;
    float cloud=sat702((noise702(13*u+2*b,14*v)+.42f*noise702(41*u,42*v)-.7f)*3)*sat702((d+.14f)*9);
    surface=surface*(.65f+.5f*b);
    if(lava){
     float hot=sat702(1-fabsf(n-ocean)*(w==3?13:24));
     surface=(w==3?C702{.36f,.055f,.02f}:C702{.075f,.125f,.19f})*(.45f+b)+C702{1,.21f,.015f}*(hot*1.6f);
     surface=surface*(light+.4f)+C702{1,.65f,.06f}*(hot*hot);
     cloud*=.29f;
    }else surface=surface*light;
    if(small){
     surface=C702{.32f,.76f,.15f}*((.7f+.3f*b)*light);cloud=0;
     float road=fabsf(Y+.34f*z+.16f*X);
     if(road<.115f)surface=(road>.094f?C702{1,.88f,.48f}:C702{.28f,.23f,.34f})*light;
     if(hypotf(X+.32f,Y+.54f)<.2f)surface=Y<-.57f?C702{.96f,.28f,.08f}:C702{1,.89f,.55f};
     if(fabsf(X+.32f)<.045f&&Y>-.52f&&Y<-.35f)surface={.14f,.12f,.2f};
    }
    float ring=sat702(1-fabsf(d)*10)*sat702(t*6);
    C702 globe=surface*(1-cloud)+C702{1,1,1}*(cloud*light)+sky*((1-z)*(1-z)+.4f*sat702(1-fabsf(1-q)*20)+.28f*ring);
    float blend=sat702((1.05f-q)*25);
    c=c*(1-blend)+globe*blend;
   }else if(w&&q<1.36f)c=c+sky*(.25f*sat702((1.36f-q)*3.2f));
   if(!art&&(kai||small)&&q>1.08f){
     c=c+C702{.23f,.09f,.31f}*(.3f+.65f*y/288.f);
     float m=hypotf(x-89,y-63);
     if(kai&&m<14)c=c+C702{.86f,.62f,1}*(.4f+.6f*sat702((95-x)/16.f));
   }
   if(!art&&(branch==702||branch==705)&&q>1.04f&&c.b>.35f&&c.b>c.r*1.2f){
     if(branch==702)c={c.b,.73f*c.b+.27f*c.g,c.r};
     else c={.8f*c.b,c.r,c.b};
   }
   p[0]=sat702(c.r)*255;p[1]=sat702(c.g)*255;p[2]=sat702(c.b)*255;
  }
 }
}

extern "C" int DFPlanetFrame();
extern "C" int GoldTime702();
extern "C" int GoldPoint702(int);

static int render(int s){
 static ImTextureData* tex=nullptr;
 static int loaded=0,done=0;
 static bool registered=false;
 int branch=s/1000,frame=s%1000-1;
 int world=s?world702(Battle_GetStage()):-1;
 bool use=(branch==702||branch==703||branch==704||branch==705)&&!counter706()&&(world==2||world==3||world==43||world==7||world==15||world==42);
 if(!use&&!tex)return s;
 ImGuiContext *ctx=ImGui::GetCurrentContext();
 if(!ctx||!ctx->WithinFrameScope||!(ImGui::GetIO().BackendFlags&ImGuiBackendFlags_RendererHasTextures))return s;
 if(use&&!tex&&frame<0){
   FILE* fp=std::fopen((branch==704||branch==705)?"assets/dramatic/Cell.rgba":"assets/dramatic/Son.rgba","rb");
   if(!fp)return s;
   tex=IM_NEW(ImTextureData)();
   tex->Create(ImTextureFormat_RGBA32,4096,2304);
   size_t size=4096u*2304*4;
   bool ok=std::fread(tex->Pixels,1,size,fp)==size;std::fclose(fp);
   if(!ok){IM_DELETE(tex);tex=nullptr;return s;}
   loaded=branch;done=0;registered=false;
 }
 if(!tex)return s;
 int sample=use&&loaded==branch&&!tex->WantDestroyNextFrame?s:0;
 if(!sample&&!registered){IM_DELETE(tex);tex=nullptr;loaded=0;return s;}
 if(sample){
  if(!registered){
   first=done;end=frame>=0?64:done+1;
   if(world==42){
    FILE *clouds=std::fopen("assets/dramatic/kaio.rgb","rb");
    static unsigned char rgb[512*288*3];
    if(clouds)std::fseek(clouds,long(done)*sizeof rgb,SEEK_SET);
    sheet=tex;kaio=branch*1000;
    for(int k=done;k<end;k++){
     if(clouds&&std::fread(rgb,1,sizeof rgb,clouds)==sizeof rgb){
      for(int i=0;i<512*288;i++)for(int c=0;c<3;c++)origin[i*4+c]=rgb[i*3+c];
     }else if(!k)for(int y=0;y<288;y++)memcpy(origin+2048*y,tex->Pixels+y*16384,2048);
     sky(k);
    }
    if(clouds)std::fclose(clouds);
    sheet=nullptr;kaio=0;
   }else globe702(tex->Pixels,world,branch);
   done=end;
   if(done==64){
    __real__ZN5ImGui19RegisterUserTextureEP13ImTextureData(tex);registered=true;
    std::fprintf(stderr,"DF staged ready %d world %d frame %d\n",branch,world,frame);
   }
  }
  if(tex&&loaded==branch&&frame>=0&&frame<64){
   ImVec2 sz=ImGui::GetIO().DisplaySize;
   float sampleF=frame;
   static int hold704;
   if(branch==704&&frame==57)hold704++;else if(frame<57)hold704=0;
   if(world==42&&branch==703){
    int n=progress6127();
    if(n>=0&&n<145&&frame==n*64/145)sampleF=n*64.f/145.f;
   }
   int idx=int(sampleF);
   auto dl=ImGui::GetForegroundDrawList();
   for(int a=0;a<=1&&idx+a<64;a++){
    int k=idx+a;
    float u=(k%8)*.125f,v=(k/8)*.125f;
    float z=world==42?.005f*(1-sampleF/64.f):branch==704?.000105f*(frame+hold704):0;
    int alpha=a?int(255*(sampleF-idx)):255;
    if(alpha)dl->AddImage(tex->GetTexRef(),ImVec2(0,0),sz,ImVec2(u+.00013f+z,v+.00022f+z),ImVec2(u+.12487f-z,v+.12478f-z),IM_COL32(255,255,255,alpha));
   }
   if(frame>58)ImGui::GetForegroundDrawList()->AddRectFilled(ImVec2(0,0),sz,IM_COL32(255,255,255,(frame-58)*51)); if(frame==0||frame==32||frame==63)std::fprintf(stderr,"DF orbital frame %d %d\n",branch,frame);
  }
 }
 if(tex&&!sample){
  if(tex->Status==ImTextureStatus_Destroyed){
    ImGui::UnregisterUserTexture(tex);IM_DELETE(tex);tex=nullptr;loaded=0;
  }else if(!tex->WantDestroyNextFrame)tex->WantDestroyNextFrame=true;
 }

 return sample?0:s;
}
}
extern "C" int __wrap_DFPlanetFrame(){
 int s=__real_DFPlanetFrame();
 if(!sheet)return staged::render(s);
 if(kaio){
  if(s==kaio&&tick<64)sky(tick++);
  if(s!=kaio||tick==64){__real__ZN5ImGui19RegisterUserTextureEP13ImTextureData(sheet);sheet=nullptr;kaio=0;}
  return s;
 }
 if(tick<64){
  if(s==705000)surface(tick++);
  if(tick==64||s!=705000)__real__ZN5ImGui19RegisterUserTextureEP13ImTextureData(sheet);
 }
 int h=after706();
 if(!counter706()||(!s&&h<0)){sheet=nullptr;return s;}
 if(h>=0&&tick==64){
  ImGuiContext *ctx=ImGui::GetCurrentContext();
  if(ctx&&ctx->WithinFrameScope&&last!=ctx->FrameCount){
   last=ctx->FrameCount;
   float key=h<32?h:h<173?32+31.f*(h-32)/141.f:63;
   int k=int(key);
   float u=(k%8)*.125f,v=(k/8)*.125f;
   auto d=ImGui::GetBackgroundDrawList();auto sz=ImGui::GetIO().DisplaySize;
   if(h!=200){
    for(int a=0;a<=1&&k+a<64;a++){
     float x=((k+a)%8)*.125f,y=((k+a)/8)*.125f;
     int alpha=a?int(255*(key-k)):255;
     float z=.006f*(1-key/63.f);
     if(alpha)d->AddImage(sheet->GetTexRef(),ImVec2(0,0),sz,ImVec2(x+.00013f+z,y+.00022f+z),ImVec2(x+.12487f-z,y+.12478f-z),IM_COL32(255,255,255,alpha));
    }
   }
   else {
    for(int i=0;i<96;i++){
     float x=i/96.f,y=(i+1)/96.f;
     float a=1-smooth((x-.395f)/.21f);
     if(a<=0)break;
     d->AddImage(sheet->GetTexRef(),ImVec2(x*sz.x,0),ImVec2(y*sz.x,sz.y),ImVec2(u+.00013f+.12474f*(x+.11f),v+.00022f),ImVec2(u+.00013f+.12474f*(y+.11f),v+.12478f),IM_COL32(255,255,255,int(255*a)));
    }
   }   if(h>=23&&h<200){
      float u=ImClamp((h-23)/151.f,0.f,1.f);
      float f=u*(.68f+.32f*u);
      ImVec2 pos(sz.x*(.49f+.34f*f),sz.y*(.426f-.389f*f));
      float r=sz.y*(.015f+.005f*sinf(h*.16f))*ImClamp(u*32.f,0.f,1.f);
      if(r>.1f){
       float tail=sz.x*.08f*ImClamp(u*5.f,0.f,1.f);
       d->AddTriangleFilled({pos.x-tail,pos.y+tail*.644f},{pos.x,pos.y-r*.14f},{pos.x,pos.y+r*.14f},IM_COL32(150,205,255,175));
       for(int i=12;i>0;i--)d->AddCircleFilled(pos,r*i*.25f,IM_COL32(115,190,255,18),28);
       d->AddLine({pos.x-r*2,pos.y},{pos.x+r*2,pos.y},IM_COL32(218,247,255,225),1.6f);
       d->AddLine({pos.x,pos.y-r*2},{pos.x,pos.y+r*2},IM_COL32(218,247,255,225),1.6f);
       d->AddCircleFilled(pos,r*.55f,IM_COL32(255,255,255,255),24);
      }
   }
   if(h>=15&&!amb){amb=1;int id=(Battle_GetStage()==2||Battle_GetStage()==3)?3:15;MapBgm_PlayEx(0x10ba4+id,96,0);std::fprintf(stderr,"706 destroyed ambient %d\n",id);}
   
   if(h==0||h==32||h==63||h==200)std::fprintf(stderr,"706 orbit held %d %d\n",h,k);
  }
  return 705000;
 }
 return s;
}

extern "C" int horizon706(){return sheet&&amb&&counter706()&&after706()>=15;}
extern "C" void __real_MapBgm_SetVolume(int);
extern "C" void __wrap_MapBgm_SetVolume(int v){__real_MapBgm_SetVolume(horizon706()?81:bed6127(v));}

extern "C" void __real_StgFx_DrawPost(),GfxPost_DrawTintRect(unsigned long long,float*);
extern "C" void __wrap_StgFx_DrawPost(){
 __real_StgFx_DrawPost();
 if(horizon706()&&after706()==200){
  float ink[4]={2,1,5,128};GfxPost_DrawTintRect(0x44,ink);
 }
}


extern "C" int hue6127();
extern "C" int impactTime6127();
static void impact6127(){
 auto ctx=ImGui::GetCurrentContext();
 if(!ctx||!ctx->WithinFrameScope)return;
 static int last=-1;
 if(last==ctx->FrameCount)return;
 last=ctx->FrameCount;
 int h=impactTime6127();
 auto s=ImGui::GetIO().DisplaySize;
 auto d=ImGui::GetForegroundDrawList();
 if(h>=-200&&h<-120){
  float pulse=sinf((h+200)*.03927f);
  auto col=IM_COL32(205,82,255,int((hue6127()==2?150:102)*pulse));
  d->AddRectFilledMultiColor({0,0},s,col,0,0,col);
 }
 if(h>=-400&&h< -358){
  float f=ImClamp((h+400)/6.f,0.f,1.f)*ImClamp((-358-h)/27.f,0.f,1.f);
  auto col=IM_COL32(255,192,18,int(f*160));
  d->AddRectFilledMultiColor({0,0},s,0,col,col,0);
 }
 if(h<(hue6127()==3?7:10)||h>=18)return;
 float u=(h-10)/7.f;
 int hue=hue6127();
 int g=hue==1?195:242,b=hue==2?165:255;
 if(h>=10)d->AddRectFilled({0,0},s,IM_COL32(hue==0?209:255,g,b,int(255*u*u)));
 if(hue==3&&h<18){
  for(int i=0;i<74;i++){
   float a=(h-7)*.114f-((i*37)%61)*.0061f;
   if(a<=0||a>=1)continue;
   float y=((i*17)%47)/46.f-.5f;
   float x=(i%7<4?1.f:-1.f)*(.025f+(.09f+.16f*((i*3)%13)/12.f)*a+.047f*sinf(7.f*i));
   ImVec2 pos(s.x*(.5f+x),s.y*(.5f+y*(.30f+.36f*a)-a*.08f));
   d->AddLine(pos,{pos.x+s.x*x*.09f,pos.y-s.y*(.005f+.007f*(i%3))},IM_COL32(18,100,196,int(248*4*a*(1-a))),s.y*(.0035f+.0012f*(i%4)));
  }
 }
}
extern "C" int incoming702(float*,float*,float*);
static void spill702(){
 auto ctx=ImGui::GetCurrentContext();
 if(!ctx||!ctx->WithinFrameScope)return;
 static int last=-1;
 if(last==ctx->FrameCount)return;
 last=ctx->FrameCount;
 float x,y,t;
 if(!incoming702(&x,&y,&t))return;
 auto d=ImGui::GetForegroundDrawList();
 auto s=ImGui::GetIO().DisplaySize;
 ImVec2 a(x*s.x,y*s.y);
 float r=(.032f+.042f*t)*s.y;
 if(x<-.2||x>1.2||y<0||y>1)return;
 float f=ImMin(1.f,t*6);
 for(int i=28;i>0;i--){
   float k=i/28.f;
   d->AddCircleFilled(a,r*k*3.2f,IM_COL32(214,48,255,int(24*f*(1-k))),36);
 }
 for(int i=8;i>0;i--){
   float k=i/8.f;
   d->AddCircleFilled(a,r*k,IM_COL32(255,240,255,int(135*f*(1-k))),28);
 }
}
extern "C" int __real_DragonLight();
extern "C" int __wrap_DragonLight(){
 impact6127();spill702();int age=__real_DragonLight();
 if(age<105||age>232)return age;
 auto ctx=ImGui::GetCurrentContext();
 if(!ctx||!ctx->WithinFrameScope)return age;
 static int prev=-1;
 if(prev==ctx->FrameCount)return age>=177?0:age;
 prev=ctx->FrameCount;
 auto d=ImGui::GetForegroundDrawList();
 auto s=ImGui::GetIO().DisplaySize;
 unsigned seed=701;
 auto rand01=[&](){seed=1664525u*seed+1013904223u;return (seed>>8)/16777216.f;};
 auto sat=[](float x){return ImClamp(x,0.f,1.f);};
 float flare=sat((age-173)/14.f)*sat((204-age)/15.f);
 if(flare>0){
   ImVec2 c(s.x*.49f,s.y*.47f);
   for(int i=36;i>0;i--){
    float r=s.y*(.07f+flare*.87f)*i/36;
    d->AddCircleFilled(c,r,IM_COL32(255,223-2*i,142-3*i,int(14*flare)),64);
   }
   d->AddRectFilled({0,0},s,IM_COL32(255,245,210,int(255*flare*flare)));
 }
 for(int i=0;i<147;i++){
  float a=rand01()*6.283185f,b=rand01(),v=rand01(),phase=rand01();
  float t=(age-157-37*b)/43;
  if(t<0||t>=1)continue;
  float off=(.04f+t*(.35f+v*.46f));
  float x=s.x*.49f+s.y*(off*cosf(a)+t*t*.32f);
  float y=s.y*(.44f+off*sinf(a)+.11f*t*t);
  float w=s.y*(.001f+.009f*phase)*(1-t),rot=a+9*v*t;
  int alpha=int(212*sat(8*t)*sat(3*(1-t))*(1-flare));
  int col=age<188?IM_COL32(49,31,19,alpha):IM_COL32(255,250,215,alpha);
  d->AddLine({x,y},{x+w*cosf(rot)*2,y+w*sinf(rot)*2},col,w*(.75f+.4f*sinf(t*23)));
 }
 return age>=177?0:age;
}

