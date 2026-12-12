#include "catalogo.h"
struct WishView { int dragon,choice,phase,yes,owned,remaining,speech; };
static WishView wishView={-1};
extern "C" void Port_WishView(int dragon,int choice,int phase,int yes,int owned,int remaining,int speech){
    std::lock_guard<std::mutex> lock(sEsenciaWishMutex);
    wishView={dragon,choice,phase,yes,owned,remaining,speech};
}
static void wishIcon(ImDrawList *d,int kind,float x,float y,float k,ImU32 ink){
    auto p=[&](float a,float b){return ImVec2(x+a*k,y+b*k);};
    if(kind==0){
        d->AddTriangleFilled(p(2,-10),p(-7,2),p(1,2),ink);
        d->AddTriangleFilled(p(7,-2),p(-2,10),p(-1,-2),ink);
    }else if(kind==1){
        d->AddCircleFilled(p(0,-5),4*k,ink);
        d->AddRectFilled(p(-7,1),p(7,8),ink,3*k);
    }else if(kind==2){
        d->AddCircle(p(0,0),8*k,ink,16,2*k);
        d->AddLine(p(-3,-3),p(3,-3),ink,k);d->AddLine(p(3,-3),p(-3,3),ink,k);d->AddLine(p(-3,3),p(3,3),ink,k);
    }else{
        d->AddTriangle(p(-9,6),p(-2,-6),p(5,6),ink,1.5f*k);
        d->AddLine(p(2,-1),p(5,-5),ink,1.5f*k);d->AddLine(p(5,-5),p(10,6),ink,1.5f*k);
    }
}

static void drawWishCatalog(const WishView &v,int fade){
    if(v.phase<1||v.dragon<0||fade>=128)return;
    const bool es=Port_Setting("mod_language",1)==1;
    const float k=gUiPresentH/720.f,cx=gUiPresentX+gUiPresentW*.5f,y=gUiPresentY;
    const float safe=SDL_min(gUiPresentW, gUiPresentH*16.f/9.f);
    const float width=SDL_min(safe-48*k,620*k),left=cx-width*.5f;
    auto*d=ImGui::GetForegroundDrawList();
    auto*f=sModBodyFont?sModBodyFont:ImGui::GetFont();
    auto*t=sModTitleFont?sModTitleFont:f;
    auto color=[&](int r,int g,int b,int a){return IM_COL32(r,g,b,a*(128-fade)/128);};
    auto gold=color(247,201,123,255),white=color(255,245,228,255),bg=color(21,15,30,241);
    auto box=[&](float x,float top,float w,float h){d->AddRectFilled({x,top},{x+w,top+h},bg,5*k);d->AddLine({x,top},{x+w,top},gold,k);};
    auto label=[&](float x,float top,const char*s,float size,ImU32 ink,float wrap=0.f){d->AddText(f,size*k,{x,top},ink,s,nullptr,wrap);};
    static const char *reverseTitles[][2]={
#include "titulos.inc"
    };
    auto title=[&](int index){return v.dragon==3?reverseTitles[index-starts[3]][es]:wishes[index].title[es];};
    const char*names[]={"Shenron","Porunga","Ultimate Shenron","Super Shenron"};
    float hx=cx-safe*.5f+24*k;
    float hw=t->CalcTextSizeA(25*k,99999,0,names[v.dragon]).x+30*k;
    box(hx,y+20*k,hw,38*k);
    d->AddText(t,25*k,{hx+15*k,y+25*k},gold,names[v.dragon]);
    const int start=starts[v.dragon],count=starts[v.dragon+1]-start;
    const WishEntry &w=wishes[start+v.choice];
    const char*kind[][4]={{"Code","Fighter","Zeni","Stage"},{"Truco","Personaje","Zeni","Escenario"}};
    if(v.phase==2){
        const float top=y+252*k;
        const int first=SDL_clamp(v.choice-2,0,SDL_max(0,count-4));
        char status[70];snprintf(status,sizeof status,es?"Deseos restantes  %d     %d / %d":"Wishes left  %d     %d / %d",v.remaining,v.choice+1,count);
        box(left,top,width,256*k);label(left+15*k,top+7*k,status,15,gold);
        for(int i=first;i<SDL_min(first+4,count);i++){
            const WishEntry &row=wishes[start+i];float yy=top+(31+43*(i-first))*k;
            if(i==v.choice)d->AddRectFilled({left+4*k,yy},{left+width-4*k,yy+42*k},color(87,52,82,246),3*k);
            wishIcon(d,row.kind,left+16*k,yy+21*k,k,gold);label(left+34*k,yy+2*k,kind[es][row.kind],13,gold);
            if(v.owned&(1<<i))label(left+width-94*k,yy+3*k,es?"Obtenido":"Owned",13,gold);
            label(left+34*k,yy+18*k,title(start+i),17,white);
        }
        label(left+15*k,top+211*k,w.description[es],16,white,width-30*k);
    }else if(v.phase==3||v.phase==4){
        float top=y+338*k;box(left,top,width,153*k);
        label(left+16*k,top+9*k,v.phase==3?(es?"Confirmar deseo":"Confirm wish"):(es?"Deseo concedido":"Wish granted"),18,gold);
        wishIcon(d,w.kind,left+17*k,top+48*k,k,gold);label(left+35*k,top+35*k,title(start+v.choice),20,white);
        label(left+16*k,top+65*k,w.description[es],16,white,width-32*k);
        if(v.phase==3){
            const char* options[]={es?"Pedir deseo":"Make wish",es?"Volver":"Go back"};
            for(int i=0;i<2;i++){float x=left+(16+144*i)*k;
                if(v.yes==(i==0))d->AddRectFilled({x,top+107*k},{x+135*k,top+142*k},color(109,67,106,255),4*k);
                label(x+10*k,top+114*k,options[i],17,white);}
        } else if(!w.kind){
            label(left+16*k,top+115*k,es?"Consulta el código en el archivo de Bulma.":"View the code in Bulma's archive.",16,gold);
        }else label(left+16*k,top+115*k,es?"Continuar":"Continue",16,gold);
    }
    static const char*super[][2]={
#include "subtitulos.inc"
    };
    static const char*other[][2]={
#include "dialogos.inc"
    };
    const char*text=nullptr;
    if(v.dragon==3 && v.speech>0 && v.speech<12)text=super[v.speech][es];
    if(v.dragon!=3 && v.speech>=0 && v.speech<16)text=other[v.speech][es];
    if(text&&*text){const float w=SDL_min(width,f->CalcTextSizeA(20*k,99999,0,text).x+32*k);
        const float h=f->CalcTextSizeA(20*k,99999,w-30*k,text).y+22*k;
        const float x=cx-w/2,top=y+gUiPresentH-24*k-h;
        box(x,top,w,h);label(x+15*k,top+10*k,text,20,white,w-30*k);}
}

