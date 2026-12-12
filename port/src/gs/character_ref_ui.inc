#include <mutex>
static std::atomic<int> characterRefCursor{-1};
struct RefCodeView { int page, row, known; unsigned sequence; int count, notice, active; };
static std::mutex refCodeMutex;
static RefCodeView refCodeView{};
extern "C" void Port_RefPanel(int row) { characterRefCursor.store(row); }
extern "C" void Port_RefCodeView(int page, int row, int known, unsigned seq, int count, int notice, int active) {
    std::lock_guard<std::mutex> guard(refCodeMutex);
    refCodeView = {page,row,known,seq,count,notice,active};
}

static SDL_GPUTexture *bulmaPlate;
extern "C" SDL_GPUTexture *BulmaStreetTexture() {
    if(characterRefCursor.load()<0)return nullptr;
    if(!bulmaPlate){
        char file[1400];snprintf(file,sizeof file,"%sbulma-calle.rgba",SDL_GetBasePath());
        FILE *f=fopen(file,"rb");
        if(f){size_t n=1920*824*4;auto *rgba=(unsigned char*)malloc(n);
            if(rgba && fread(rgba,1,n,f)==n)bulmaPlate=Ui_Texture(rgba,1920,824);
            else free(rgba);
            fclose(f);
        }
    }
    return bulmaPlate;
}
extern "C" int Port_RefWindStep(){return (int)(SDL_GetTicks()%5760);}
extern "C" SDL_GPUTexture *BulmaCloudTexture(){
    static SDL_GPUTexture *cloud;
    if(!bulmaPlate || !Port_Setting("mod_title_motion",1))return nullptr;
    if(!cloud){
        char path[1400];snprintf(path,sizeof path,"%sbulma-brisa.rgba",SDL_GetBasePath());
        FILE*f=fopen(path,"rb");if(f){size_t n=7712*1704*4;auto *pix=(unsigned char*)malloc(n);
        if(pix && fread(pix,1,n,f)==n)cloud=Ui_Texture(pix,7712,1704);else free(pix);fclose(f);}
    }
    return cloud;
}
static void refIcon(ImDrawList*d,ImVec2 c,float r,int id){
    ImU32 ink=IM_COL32(239,249,255,255);
    auto p=[&](float x,float y){return ImVec2(c.x+r*x,c.y+r*y);};
    auto l=[&](float x,float y,float a,float b){d->AddLine(p(x,y),p(a,b),ink,r*.15f);};
    if(id==2){
        if(auto *face=ms_art(60,false)){d->AddImageRounded(ImTextureRef((ImTextureID)(intptr_t)face),p(-1,-1),p(1,1),ImVec2(0,0),ImVec2(1,1),IM_COL32_WHITE,r*.6f);return;}
        d->AddTriangleFilled(p(-.8f,-1),p(-.65f,.4f),p(.2f,.3f),ink);d->AddTriangleFilled(p(.8f,-1),p(.65f,.4f),p(-.2f,.3f),ink);
    }else if(id==3){
        l(-.8f,-.33f,.75f,-.33f);l(.75f,-.33f,.35f,-.75f);l(-.75f,.33f,.8f,.33f);l(-.75f,.33f,-.35f,.75f);
    }else if(id==1){
        for(int i=0;i<2;i++){float x=-.7f+.7f*i;l(x,-.6f,x+.6f,0);l(x+.6f,0,x,.6f);}
    }else{d->AddCircle(c,.75f*r,ink,24,r*.14f);l(0,-.46f,0,.02f);l(0,.02f,.38f,.23f);}
}
static void refKey(ImDrawList*d,ImVec2 c,float k,int key){
    if(key==4||key==5){mod_pad_glyph(d,key==4?MP_SQUARE:MP_CROSS,c,k);return;}
    if(key<4){
        float dx=key==2?-1:key==3?1:0,dy=key==0?-1:key==1?1:0;
        auto p=[&](float f,float s){return ImVec2(c.x+k*(dx*f-dy*s),c.y+k*(dy*f+dx*s));};
        d->AddLine(p(-6,0),p(4,0),IM_COL32_WHITE,2*k);
        d->AddTriangleFilled(p(7,0),p(1,-5),p(1,5),IM_COL32_WHITE);
    }else{
        auto *font=ImGui::GetFont();const char*t=key==6?"L1":"R1";float fs=9*k;
        d->AddRect(ImVec2(c.x-9*k,c.y-6*k),ImVec2(c.x+9*k,c.y+6*k),IM_COL32_WHITE,2*k,0,k);
        auto z=font->CalcTextSizeA(fs,100,0,t);d->AddText(font,fs,ImVec2(c.x-z.x/2,c.y-z.y/2),IM_COL32_WHITE,t);
    }
}
static void character_ref_draw(int row){
    RefCodeView v;{std::lock_guard<std::mutex> lock(refCodeMutex);v=refCodeView;}
    const bool es=Port_Setting("mod_language",1)==1;
    const char* main[]={es?"Trucos":"Cheats",es?"Ver repeticiones":"View replays"};
    const char* sub[]={es?"Introducir código":"Enter code",es?"Trucos descubiertos":"Discovered cheats",es?"Códigos de los dragones":"Dragon codes"};
    const char* cheats[]={es?"Cámara lenta":"Slow motion","Turbo",es?"Bills imparcial":"Impartial Beerus","Switcharoo"};
    const char* descriptions[]={es?"Al 75 % de velocidad hasta puedo analizar los golpes de Vegeta.":"At 75% speed I can finally study Vegeta’s punches.",es?"¡Al 150 %! A ver si ahora Goku llega a tiempo.":"150% speed! Maybe Goku will actually be on time.",es?"Tienes 20 segundos. Pasa la marca con un golpe o Bills te trae el postre. Y explota.":"You have 20 seconds. Hit a rival to pass the mark, or Beerus serves dessert. It explodes.",es?"Cada 30 segundos intercambio dos rivales. ¡Los que estaban KO siguen de siesta!":"Every 30 seconds I swap two opponents. Anyone knocked out gets to keep napping!"};
    const char* replies[]={es?"Diez pulsaciones. Mi invento se encarga del resto.":"Ten presses. My invention handles the rest.",es?"¡Funciona! Otro invento para tu colección.":"It works! Another invention for your collection.",es?"Ese ya lo anoté. ¡También inventé la memoria!":"Already logged. I invented a memory for this thing, too!",es?"Mmm… esa secuencia no enciende ni la cafetera. Prueba otra vez.":"Hmm… that sequence wouldn’t start my coffee maker. Try again.",es?"¡Falló el guardado! Revisa el perfil e inténtalo otra vez.":"Save failed! Check your profile and try again."};
    auto*d=ImGui::GetForegroundDrawList();auto*font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    ImVec2 sz=ImGui::GetIO().DisplaySize;float k=sz.y/448.f,x=18*k,w=ImMin(sz.x*.49f,300*k),top=174*k;
    ImU32 navy=IM_COL32(16,32,51,242),teal=IM_COL32(120,232,219,255);
    if(Port_Setting("mod_title_motion",1)){
        float t=(float)ImGui::GetTime();
        for(int j=0;j<4;j++){
            float bx=fmodf(t*.037f+1.f+j*.017f,1.12f)*sz.x-.07f*sz.x;
            float by=(.125f+.012f*j+.008f*sinf(t*.6f+j))*sz.y;
            float wing=(1.f+2.1f*sinf(4.7f*t+j))*k;
            ImU32 col=IM_COL32(51,75,93,195);
            d->AddLine(ImVec2(bx-3.4f*k,by-wing),ImVec2(bx,by),col,1.1f*k);
            d->AddLine(ImVec2(bx,by),ImVec2(bx+3.4f*k,by-wing*.82f),col,1.1f*k);
        }
    }
    int ids[4]={},n=v.page==0?2:v.page==1?2+(v.active!=0):0;
    if(v.page==3||v.page==4)for(int i=0;i<4;i++)if((v.page==4?v.active:v.known)&(1<<i))ids[n++]=i;
    int sel=v.page?v.row:row;
    float ph=v.page==2?106.f:48.f+31.f*ImMax(n,1)+(v.page==4?26.f:0.f);
    d->AddRectFilled(ImVec2(x,top),ImVec2(x+w,top+ph*k),navy,5*k);
    auto text=[&](float xx,float yy,float fs,const char*t,ImU32 color){d->AddText(font,fs*k,ImVec2(xx,yy),color,t);};
    text(x+10*k,top+8*k,19,v.page==0?(es?"Archivo de Bulma":"Bulma’s archive"):v.page==1?main[0]:sub[v.page==4?2:v.page==3],teal);
    if(v.page==2){
        text(x+10*k,top+39*k,13,es?"Pulsa los 10 botones en orden":"Press the 10 buttons in order",IM_COL32_WHITE);
        for(int i=0;i<10;i++){
            float cell=(w-14*k)/10;ImVec2 c(x+7*k+(i+.5f)*cell,top+75*k);
            d->AddCircleFilled(c,cell*.44f,i<v.count?IM_COL32(42,106,115,255):IM_COL32(41,57,75,255),24);
            if(i<v.count)refKey(d,c,ImMin(k,cell/21.f),(v.sequence>>(3*(v.count-1-i)))&7);
            else if(i==v.count)d->AddCircle(c,cell*.44f,teal,24,k);
        }
    }
    for(int i=0;i<n;i++){
        float yy=top+(39+i*31)*k;const char*label=v.page==0?main[i]:v.page==1?sub[i]:cheats[ids[i]];
        if(i==sel)d->AddRectFilled(ImVec2(x+5*k,yy),ImVec2(x+w-5*k,yy+28*k),IM_COL32(37,90,102,255),3*k);
        if(v.page>=3)refIcon(d,ImVec2(x+18*k,yy+14*k),9*k,ids[i]);
        text(x+(v.page>=3?34:12)*k,yy+5*k,15,label,IM_COL32_WHITE);
        if(v.page==3)text(x+w-34*k,yy+8*k,11,(v.active&(1<<ids[i]))?(es?"Sí":"On"):(es?"No":"Off"),teal);
    }
    if(v.page==4 && sel>=0 && sel<n){
        static const char *const codes[]={
#include "combinaciones.inc"
        };
        float cell=(w-14*k)/10;
        for(int j=0;j<10;j++)
            refKey(d,ImVec2(x+7*k+(j+.5f)*cell,top+(48+31*n)*k),ImMin(k,cell/21.f),codes[ids[sel]][j]-'0');
    }
    if(v.page==3&&!n)text(x+10*k,top+42*k,13,es?"Tu lista está vacía.":"Your list is empty.",IM_COL32_WHITE);
    if(v.page>=2){
        const char*msg=v.notice?replies[ImClamp(v.notice,0,4)]:v.page>=3&&n?descriptions[ids[ImClamp(sel,0,n-1)]]:replies[0];
        ImFont *body=ImGui::GetFont();
        float b=sz.x*.70f,wrap=ImMin(192*k,sz.x*.38f),fs=12.6f*k;
        ImVec2 z=body->CalcTextSizeA(fs,10000,wrap,msg);
        float a=b-z.x-18*k,yy=sz.y*.26f;
        ImU32 shade=IM_COL32(28,22,36,230);
        ImVec2 low(b,yy+z.y+14*k);
        d->AddRectFilled(ImVec2(a,yy),low,shade,5*k);
        d->AddTriangleFilled(ImVec2(b,low.y-12*k),ImVec2(b+7*k,low.y-5*k),ImVec2(b,low.y-4*k),shade);
        d->AddText(body,fs,ImVec2(a+9*k,yy+7*k),IM_COL32_WHITE,msg,nullptr,wrap);
    }
    const ModPadHint hints[]={{MP_DPAD,es?"Elegir":"Choose"},{MP_CROSS,v.page==4?(es?"Introducir código":"Enter code"):v.page==3?(es?"Cambiar":"Toggle"):(es?"Abrir":"Open")},{MP_TRIANGLE,es?"Volver":"Back"}};
    bool back=v.page==2||(!n&&v.page==3);mod_pad_hints(d,ImVec2(x,423*k),sz.x-2*x,k,back?hints+2:hints,back?1:3,12);
}

struct BulmaHud {
    int rules, mark, bills, swap, count;
    int side[16], chara[16], hp[16];
};
static std::mutex bulmaHudMutex;
static BulmaHud bulmaHud{};
static std::atomic<bool> bulmaHudOn{false};
extern "C" void Port_RulesView(int rules,int mark,int bills,int swap,const int *side,const int *chara,const int *hp,int count){
    std::lock_guard<std::mutex> lock(bulmaHudMutex);
    bulmaHud={rules,mark,bills,swap,count};
    for(int i=0;i<count && i<16;i++){bulmaHud.side[i]=side[i];bulmaHud.chara[i]=chara[i];bulmaHud.hp[i]=hp[i];}
    bulmaHudOn.store(rules && count);
}
extern "C" unsigned gGsFrame;
static std::atomic<unsigned> bulmaMini[16];
extern "C" void Port_BulmaMini(int actor,int side,int slot){
    if((unsigned)actor<16 && bulmaHudOn.load())bulmaMini[actor].store((gGsFrame<<5)|(slot<<1)|side);
}
static void bulmaReserveBadge(ImDrawList*d,ImVec2 lo,ImVec2 hi,float k,int me,int target);
static void bulmaBadge(ImDrawList*d,ImVec2 p,float r){
    d->AddCircleFilled(p,r+1,IM_COL32(46,25,63,255),28);
    refIcon(d,p,r*.85f,2);
    d->AddCircle(p,r,IM_COL32(236,166,255,255),28,ImMax(1.f,r*.14f));
}
static void bulmaMarked(ImDrawList*d,int actor,ImVec2 p,float r){
    if(!bulmaHudOn.load())return;
    std::lock_guard<std::mutex> lock(bulmaHudMutex);
    if((bulmaHud.rules&1)&&actor==bulmaHud.mark)bulmaBadge(d,p,r);
}
static void bulmaClocks(ImDrawList*d,ImVec2 lo,ImVec2 hi,float k,bool stock){
    BulmaHud v;{std::lock_guard<std::mutex>lock(bulmaHudMutex);v=bulmaHud;}
    const float mid=(lo.x+hi.x)*.5f,r=(stock?6.8f:8.5f)*k;
    for(int id=2;id<=3;id++){
        if(!(v.rules&(1<<(id-2))))continue;
        ImVec2 c(mid+(id==2?-1:1)*49*k,lo.y+(stock?8.8f:25.f)*k);
        float t=ImClamp(id==2?v.bills/600.f:v.swap/900.f,0.f,1.f);
        d->AddCircleFilled(c,r+2*k,IM_COL32(19,25,40,235),32);
        refIcon(d,c,r*.70f,id);
        d->AddCircle(c,r,IM_COL32(103,110,129,200),32,k);
        if(t>0){d->PathArcTo(c,r,-1.5708f,-1.5708f+6.28318f*t,36);d->PathStroke(id==2?IM_COL32(226,154,252,255):IM_COL32(111,229,215,255),0,1.7f*k);}
    }
}

static void bulmaReserveBadge(ImDrawList*d,ImVec2 lo,ImVec2 hi,float k,int me,int target){
    std::lock_guard<std::mutex> lock(bulmaHudMutex);
    int m=bulmaHud.mark;if(!(bulmaHud.rules&1)||m<0||m>=16||m==me||m==target)return;
    unsigned pos=bulmaMini[m].load();if(!pos||gGsFrame-(pos>>5)>2)return;
    float y=lo.y+(91+((pos>>1)&7)*30)*k;
    bulmaBadge(d,ImVec2(pos&1?hi.x-35*k:lo.x+35*k,y),6*k);
}
