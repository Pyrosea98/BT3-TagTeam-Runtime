#include "esencia_pause_view.h"

struct EsenciaPauseView {
    char text[ESENCIA_PAUSE_ROWS][ESENCIA_PAUSE_TEXT]{};
    unsigned disabled{}, frame{};
    int count{}, selected{-1}, root{};
    EsenciaSkillPage skill{};
};
static std::mutex sEsenciaPauseMutex;
static EsenciaPauseView sEsenciaPause;
extern "C" unsigned gGsFrame;

extern "C" void Port_EsenciaPauseClear(void) {
    std::lock_guard<std::mutex> lock(sEsenciaPauseMutex);
    sEsenciaPause.count=0;
    sEsenciaPause.skill.pages=0;
}
extern "C" void Port_EsenciaPausePublish(const char *rows,int count,unsigned disabled,int selected,int root) {
    if (count<1 || count>ESENCIA_PAUSE_ROWS) return;
    std::lock_guard<std::mutex> lock(sEsenciaPauseMutex);
    memcpy(sEsenciaPause.text,rows,(size_t)count*ESENCIA_PAUSE_TEXT);
    sEsenciaPause.count=count;
    sEsenciaPause.skill.pages=0;
    sEsenciaPause.disabled=disabled;
    sEsenciaPause.selected=selected;
    sEsenciaPause.root=root;
    sEsenciaPause.frame=gGsFrame;
}

extern "C" void Port_EsenciaSkillPublish(const EsenciaSkillPage *page) {
    std::lock_guard<std::mutex> lock(sEsenciaPauseMutex);
    sEsenciaPause.skill=*page;
    sEsenciaPause.count=1;
    sEsenciaPause.frame=gGsFrame;
}

static EsenciaPauseView esencia_pause_snapshot() {
    if (!getenv("BT3_ESENCIA_INTERFACE")) return {};
    std::lock_guard<std::mutex> lock(sEsenciaPauseMutex);
    if (gGsFrame-sEsenciaPause.frame>4) return {};
    return sEsenciaPause;
}

static unsigned esencia_pause_letter(const unsigned char *&p) {
    unsigned c=*p++;
    if (c==0xc3 && *p) {
        // Common Latin-1 vowels plus ñ used by Esencia's Spanish scripts.
        switch(*p) {
            case 0x81:case 0xa1:c='a';break;
            case 0x89:case 0xa9:c='e';break;
            case 0x8d:case 0xad:c='i';break;
            case 0x93:case 0xb3:c='o';break;
            case 0x9a:case 0xba:case 0x9c:case 0xbc:c='u';break;
            case 0x91:case 0xb1:c='n';break;
        }
        if(c!=0xc3)++p;
    }
    return c>='A'&&c<='Z'?c+('a'-'A'):c;
}

static bool esencia_pause_text_equal(const char *a,const char *b) {
    const auto *x=(const unsigned char *)a,*y=(const unsigned char *)b;
    while (*x && *y)
        if(esencia_pause_letter(x)!=esencia_pause_letter(y))return false;
    return !*x && !*y;
}


static const char *esencia_pause_text(const char *text,bool es) {
    static const char *const labels[][2]={
        {"Ataque especial","Special attacks"},
        {"Técnica frenética","Rush attacks"},{"Técnica característica","Signature techniques"},
        {"Combo","Combos"},{"Transformación","Transformation"},
        {"Teletransportación","Instant Transmission"},{"Estado base al límite","Base Form at Full Power"},
        {"Combinación de meteoros","Meteor Combination"},{"Super Genkidama","Super Spirit Bomb"},
        {"Final fuerte","Heavy Finish"},{"Cañón de Ki","Ki Cannon"},
        {"Patada voladora","Flying Kick"},{"Golpe levantador","Lift Strike"},
        {"Tajo terrestre","Ground Slash"},{"Golpe corporal","Body Blow"},
        {"Oscilación fuerte","Heavy Sway"},{"Oscilación golpe levant.","Sway Lift Strike"},
        {"Oscilación tajo terrest.","Sway Ground Slash"},{"Entrada Oscilación","Sway Entry"},
        {"Golpe dragón","Dragon Strike"},{"Ataque de expulsión","Knockback Attack"},
        {"Ataque relampagueante","Lightning Attack"},{"Final frenético","Rush Finish"},
        {"Ataque frenético","Rush Attack"},{"Tornado dragón","Dragon Tornado"},
        {"Tormenta delta","Delta Storm"},{"Golpe de cañón de Ki","Ki Cannon Strike"},
        {"Impacto sónico","Sonic Impact"},{"Cargable","Chargeable"},
        {"Super Saiyajin full power","Super Saiyan Full Power"},{"Super Saiyajin fase 2","Super Saiyan 2"},
        {"Super Saiyajin fase 3","Super Saiyan 3"},{"Goku (Fin) Super Saiyajin4[45] (R3 + Down)","Goku (End) Super Saiyan 4 [45] (R3 + Down)"},
        {"Fusión [Gogeta[25]]","Fusion [Gogeta[25]]"},

        {"Combos","Combos"},{"Técnicas","Techniques"},{"Técnicas especiales","Special techniques"},
        {"Habilidades","Skills"},{"Transformaciones","Transformations"},{"Fusiones","Fusions"},
        {"Ataques básicos","Basic attacks"},{"Ataques Básicos","Basic attacks"},
        {"Ataque definitivo","Ultimate attack"},{"Técnicas definitivas","Ultimate techniques"},
        {"Puño colmillo de lobo","Wolf Fang Fist"},{"Ráfaga volley al máximo","Full Power Energy Volley"},
        {"Onda vital","Kamehameha"},{"Disco destructor","Destructo Disc"},
        {"Rayo solar","Solar Flare"},{"Teletransportación","Instant Transmission"},
    };
    for(const auto &label:labels)
        if (esencia_pause_text_equal(text,label[es ? 1 : 0])) return label[es ? 0 : 1];
    return text;
}

/* Script controller names come from gFontIconTables. For PADS use the
   PlayStation sequence, which is also the logical controller on PC. */
static void esencia_pause_detail(ImDrawList *d,ImFont *font,const char *utf8,
                                 ImVec2 pos,float available,float fs,float k,ImU32 ink) {
    struct Token {const char *native; const char *text; int glyph;};
    static const Token tokens[]={
        {"○","",MP_CIRCLE},{"□","",MP_SQUARE},{"△","",MP_TRIANGLE},{"×","",MP_CROSS},
        {"←","",MP_LEFT},{"→","",MP_RIGHT},{"↑","",MP_UP},{"↓","",MP_DOWN},
        {"Ｆ㊧","←",-1},{"Ｆ㊨","→",-1},{"＋","+",-1},{"／","/",-1},
        {"（","(",-1},{"）",")",-1},{"Ｒ３","",MP_R3},{"Ｌ２","",MP_L2},
        {"Ｌ１","L1",-1},{"Ｌ３","L3",-1},{"Ｒ１","R1",-1},{"Ｒ２","R2",-1},
        {"＊","",-1},{"♂","",-1}
    };
    auto render=[&](bool draw,float scale) {
        float x=pos.x;
        auto label=[&](const char *a,const char *b) {
            const float size=fs*scale;
            if (draw) d->AddText(font,size,ImVec2(x,pos.y+(fs-size)*.5f),ink,a,b);
            x+=font->CalcTextSizeA(size,FLT_MAX,0,a,b).x;
        };
        auto pad=[&](const char *p,const char *end) {
            for(;p<end;) {
                const Token *match=nullptr;
                for(const auto &token:tokens) {
                    const size_t n=strlen(token.native);
                    if ((size_t)(end-p)>=n && !memcmp(p,token.native,n)) {
                        match=&token;
                        break;
                    }
                }
                if (!match) { // Stop at an unknown controller sequence without reading past the argument.
                    if (draw) label(p,end);
                    else x+=font->CalcTextSizeA(fs*scale,FLT_MAX,0,p,end).x;
                    break;
                }
                if (match->glyph>=0) {
                    const float w=mod_pad_width(match->glyph)*k*scale;
                    if (draw) mod_pad_glyph(d,match->glyph,ImVec2(x+w*.5f,pos.y+fs*.58f),k*scale);
                    x+=w;
                } else if (*match->text) label(match->text,match->text+strlen(match->text));
                p+=strlen(match->native);
            }
        };
        for(const char *p=utf8;*p;) {
            const char *tag=strchr(p,'<');
            if (!tag) {label(p,p+strlen(p)); break;}
            label(p,tag);
            const char *end=strchr(tag,'>');
            if (!end) {label(tag,tag+strlen(tag)); break;}
            if (!strncmp(tag,"<PAD=",5)) pad(tag+5,end);
            else if (!strncmp(tag,"<PADS=",6)) {
                const char *comma=(const char *)memchr(tag+6,',',end-tag-6);
                pad(tag+6,comma?comma:end);
            }
            p=end+1;
        }
        return x-pos.x;
    };
    render(true,ImMin(1.f,available/ImMax(1.f,render(false,1.f))));
}

static void esencia_skill_draw(const EsenciaSkillPage &view, bool es) {
    const float h=(float)gUiPresentH, w=(float)gUiPresentW;
    const float sw=ImMin(w,h*4.f/3.f), k=h/720.f;
    const float x=gUiPresentX+(w-sw)*.5f+view.x*sw/512.f;
    const float y=gUiPresentY+view.y*h/448.f+18*k;
    const float right=x+view.width*sw/512.f;
    const float bottom=gUiPresentY+(view.y+268.f)*h/448.f;
    const float detailsBottom=ImMin(gUiPresentY+h-12*k,bottom+(view.detailCount*24.f+39.f)*k);
    const ImU32 gold=IM_COL32(249,203,127,255), bodyColor=IM_COL32(245,234,248,255);
    auto *d=ImGui::GetForegroundDrawList();
    ImFont *bold=Ui_FontBold();
    if (!bold) bold=ImGui::GetFont();
    ImFont *body=sModBodyFont?sModBodyFont:bold;
    d->AddRectFilled(ImVec2(x,y),ImVec2(right,bottom),IM_COL32(20,13,28,249),12*k,ImDrawFlags_RoundCornersTop);
    d->AddRect(ImVec2(x,y),ImVec2(right,bottom),IM_COL32(188,139,80,227),12*k,ImDrawFlags_RoundCornersTop,ImMax(1.f,k));
    const float inset=20*k;
    d->AddText(bold,25*k,ImVec2(x+inset,y+14*k),gold,es?"Habilidades":"Skills");
    char page[32];
    snprintf(page,sizeof(page),"%d / %d",view.page+1,view.pages);
    const float pw=bold->CalcTextSizeA(17*k,FLT_MAX,0,page).x;
    mod_pad_glyph(d,MP_LEFT,ImVec2(right-inset-pw-27*k,y+28*k),.78f*k);
    d->AddText(bold,17*k,ImVec2(right-inset-pw-13*k,y+19*k),bodyColor,page);
    mod_pad_glyph(d,MP_RIGHT,ImVec2(right-inset-2*k,y+28*k),.78f*k);
    d->AddText(bold,19*k,ImVec2(x+inset,y+49*k),bodyColor,esencia_pause_text(view.category,es));
    d->AddLine(ImVec2(x+inset,y+78*k),ImVec2(right-inset,y+78*k),IM_COL32(173,122,192,150),ImMax(1.f,k));
    const float row=(bottom-y-94*k)/ESENCIA_SKILL_ROWS;
    for (int i=0;i<view.count;++i) {
        const float top=y+85*k+i*row;
        const bool selected=i==view.selected;
        const bool disabled=(view.disabled&(1u<<i))!=0;
        if (selected) {
            d->AddRectFilled(ImVec2(x+11*k,top),ImVec2(right-11*k,top+row-2*k),IM_COL32(57,30,73,250),5*k);
            d->AddRect(ImVec2(x+11*k,top),ImVec2(right-11*k,top+row-2*k),gold,5*k);
        }
        char cost[16]{};
        if (view.kind[i] && view.cost[i]>=0 && view.cost[i]<=9) snprintf(cost,sizeof(cost),"%d",view.cost[i]);
        const float costWidth=bold->CalcTextSizeA(18*k,FLT_MAX,0,cost).x;
        const float costX=right-inset-costWidth-12*k;
        if (cost[0]) {
            const ImU32 tint=view.kind[i]==1?IM_COL32(117,223,255,255):gold;
            d->AddRectFilled(ImVec2(costX-7*k,top+3*k),ImVec2(costX+costWidth+7*k,top+row-5*k),IM_COL32(26,17,37,255),4*k);
            d->AddText(bold,18*k,ImVec2(costX,top+(row-18*k)*.5f),tint,cost);
            if (view.kind[i]==3) {
                const float bx=costX-22*k, cy=top+row*.5f;
                d->AddQuadFilled(ImVec2(bx+3*k,cy-7*k),ImVec2(bx-4*k,cy+1*k),
                                 ImVec2(bx+2*k,cy+1*k),ImVec2(bx-3*k,cy+8*k),IM_COL32(117,223,255,255));
            }
        }
        const float available=right-x-2*inset-(cost[0]?56*k:12*k);
        float fs=22*k;
        const char *name=esencia_pause_text(view.names[i],es);
        const float tw=body->CalcTextSizeA(fs,FLT_MAX,0,name).x;
        fs*=ImMin(1.f,available/ImMax(1.f,tw));
        d->AddText(body,fs,ImVec2(x+inset,top+(row-fs)*.5f),
                   disabled?IM_COL32(167,149,176,255):selected?gold:bodyColor,name);
    }
    if (view.total>ESENCIA_SKILL_ROWS) {
        const float begin=y+87*k, span=bottom-begin-9*k;
        const float top=begin+span*view.scroll/view.total;
        const float end=begin+span*(view.scroll+ESENCIA_SKILL_ROWS)/view.total;
        d->AddLine(ImVec2(right-6*k,begin),ImVec2(right-6*k,begin+span),IM_COL32(91,64,110,220),2*k);
        d->AddLine(ImVec2(right-6*k,top),ImVec2(right-6*k,end),gold,2*k);
    }
    d->AddRectFilled(ImVec2(x,bottom),ImVec2(right,detailsBottom),IM_COL32(20,13,28,249),10*k,ImDrawFlags_RoundCornersBottom);
    d->AddRect(ImVec2(x,bottom),ImVec2(right,detailsBottom),IM_COL32(188,139,80,227),10*k,ImDrawFlags_RoundCornersBottom,ImMax(1.f,k));
    const float detailStep=ImMin(24*k,(detailsBottom-bottom-32*k)/ImMax(1,view.detailCount));
    for(int i=0;i<view.detailCount;++i)
        esencia_pause_detail(d,body,esencia_pause_text(view.details[i],es),ImVec2(x+inset,bottom+4*k+i*detailStep),
                             right-x-2*inset,ImMin(17*k,detailStep),k,bodyColor);
    const ModPadHint hints[]={{MP_DPAD,es?"Navegar":"Navigate"},{MP_TRIANGLE,es?"Volver":"Back"}};
    mod_pad_hints(d,ImVec2(x+inset,detailsBottom-24*k),right-x-2*inset,k,hints,2,13);

}

static void esencia_pause_draw(const EsenciaPauseView &view) {
    if (!view.count || gUiPresentW<=0 || gUiPresentH<=0) return;
    const bool es=Port_Setting("mod_language",1)==1;
    if (view.skill.pages) {
        esencia_skill_draw(view.skill,es);
        return;
    }
    const float screenW=(float)gUiPresentW, screenH=(float)gUiPresentH;
    const float k=screenH/720.f;
    const float w=ImMin((view.root?405.f:478.f)*k,screenW*.83f);
    const float row=ImMin(45.f,530.f/view.count)*k, gap=3*k;
    const float height=73*k+view.count*(row+gap)+35*k;
    const float x=(float)gUiPresentX+(screenW-w)*.5f;
    const float y=(float)gUiPresentY+(screenH-height)*.5f;
    auto *d=ImGui::GetForegroundDrawList();
    ImFont *font=Ui_FontBold(); if (!font) font=ImGui::GetFont();
    ImFont *body=sModBodyFont?sModBodyFont:font;
    d->AddRectFilled(ImVec2(x-4*k,y+5*k),ImVec2(x+w+4*k,y+height+6*k),IM_COL32(5,3,9,100),14*k);
    d->AddRectFilled(ImVec2(x,y),ImVec2(x+w,y+height),IM_COL32(20,13,28,250),12*k);
    d->AddRect(ImVec2(x,y),ImVec2(x+w,y+height),IM_COL32(188,139,80,227),12*k,ImMax(1.f,1.1f*k));
    const char *title=es?"Pausa":"Pause";
    switch (view.root) {
        case 6: title=es?"¿Salir del torneo?":"Leave tournament?"; break;
        case 2: title=es?"¿Rendirse?":"Give up?"; break;
        case 3: title=es?"Nivel de COM":"CPU level"; break;
        case 4: title=es?"¿Confirmar?":"Confirm?"; break;
        case 5: title=es?"Resultado":"Result"; break;
    }
    const float titleSize=29*k;
    d->AddText(font,titleSize,ImVec2(x+23*k,y+17*k),IM_COL32(249,203,127,255),title);
    d->AddLine(ImVec2(x+23*k,y+60*k),ImVec2(x+w-23*k,y+60*k),IM_COL32(173,122,192,128),ImMax(1.f,k));
    for (int i=0;i<view.count;++i) {
        const float top=y+72*k+i*(row+gap);
        const bool selected=i==view.selected, disabled=(view.disabled&(1u<<i))!=0;
        if (selected) {
            d->AddRectFilled(ImVec2(x+14*k,top),ImVec2(x+w-14*k,top+row),IM_COL32(56,29,72,244),6*k);
            d->AddRect(ImVec2(x+14*k,top),ImVec2(x+w-14*k,top+row),IM_COL32(229,175,90,208),6*k,ImMax(1.f,k));
            const float cx=x+27*k,cy=top+row*.5f,s=3.7f*k;
            d->AddQuadFilled(ImVec2(cx,cy-s),ImVec2(cx+s,cy),ImVec2(cx,cy+s),ImVec2(cx-s,cy),
                             IM_COL32(243,194,113,255));
        }
        const char *label=view.text[i];
        static const char *const cpuLabels[2][6]={
            {"Idle", "Level 1", "Level 2", "Level 3", "Level 4", "Level 5"},
            {"Inactivo", "Nivel 1", "Nivel 2", "Nivel 3", "Nivel 4", "Nivel 5"}
        };
        if (view.root==3 && view.count==6) label=cpuLabels[es][i];
        float fs=ImMin(22*k,row*.57f);
        const float labelW=body->CalcTextSizeA(fs,FLT_MAX,0,label).x;
        fs*=ImMin(1.f,(w-64*k)/ImMax(1.f,labelW));
        d->AddText(body,fs,ImVec2(x+42*k,top+(row-fs)*.5f),
            disabled?IM_COL32(164,145,173,255):selected?IM_COL32(255,221,158,255):IM_COL32(241,231,246,255),
            label);
    }
    const ModPadHint hints[]={{MP_DPAD,es?"Elegir":"Choose"},{MP_CROSS,es?"Confirmar":"Confirm"},
                              {MP_TRIANGLE,es?"Volver":"Back"}};
    mod_pad_hints(d,ImVec2(x+22*k,y+height-27*k),w-44*k,k,hints,view.root==5?2:3,13);

}
