#include "fight_panels.h"
static std::atomic<uint64_t> sEsenciaClock{};
static std::atomic<unsigned> sEsenciaHudFrame{};
static std::atomic<uint64_t> sEsenciaCombo[6][3];
static std::atomic<uint64_t> sEsenciaRoundCue{};
static std::atomic<uint64_t> sEsenciaFinishCue{};
static std::atomic<unsigned> sEsenciaCombatPrompt[2];
extern "C" unsigned gGsFrame;

struct EsenciaTechniqueName { char text[128]; unsigned frame, started; int y, alpha; };
static std::mutex sEsenciaTechniqueLock;
static EsenciaTechniqueName sEsenciaTechNames[2][2]{};
static std::atomic<uint64_t> sEsenciaBoost[2];
static std::atomic<unsigned> sEsenciaRow[2],sEsenciaRowFrame[2]; /* round 169: a command of several buttons, a byte each */

extern "C" int Port_EsenciaTechniqueName(int side, int y, const char *text, int alpha) {
    if ((unsigned)side >= 2) return 0;
    std::lock_guard<std::mutex> lock(sEsenciaTechniqueLock);
    auto &view = sEsenciaTechNames[side][y > 315];
    if (!view.alpha || gGsFrame-view.frame>2 || strcmp(view.text,text)!=0)
        view.started = gGsFrame;
    snprintf(view.text, sizeof view.text, "%s", text);
    view.frame = gGsFrame;
    view.y = y;
    view.alpha = ImClamp(alpha,0,255);
    return 1;
}

extern "C" int Port_EsenciaTechniqueBoost(int side, int icon, int alpha, int accepted) {
    if (!getenv("BT3_ESENCIA_INTERFACE") || (unsigned)side >= 2) return 0;
    const unsigned value = (unsigned)icon | ((unsigned)ImClamp(alpha,0,255)<<8) |
                           ((unsigned)(accepted != 0)<<16);
    sEsenciaBoost[side].store(((uint64_t)gGsFrame<<32) | value);
    return 1;
}

/* Round 169: a command of up to four pictures (the game's numbers: 0-3 the buttons, 0x10-0x1F the directions, 0x20 "+"). */
extern "C" int Port_EsenciaCommandRow(int side, int count, int icons, int alpha, int accepted) {
    if (!getenv("BT3_ESENCIA_INTERFACE") || (unsigned)side >= 2 || count < 1 || count > 4) return 0;
    for (int i=0;i<count;++i) {const int c=(icons>>(i*8))&255;if (!(c<4 || (c>=0x10 && c<=0x20))) return 0;}
    sEsenciaRow[side].store((unsigned)icons);sEsenciaRowFrame[side].store(gGsFrame);
    return Port_EsenciaTechniqueBoost(side,(count<<4)|((icons>>((count-1)*8))&3),alpha,accepted);
}
/* The part of the picture a side's prompts belong to: all of it, or in a split screen its own. */
static bool esencia_part(int side,ImVec2 &origin,float &w,float &h) {
    static FpState st;
    if (!PortPanels_Read(&st) || st.viewCount<2) return false;
    const FpView &v=st.view[side];
    if (v.w<=0 || v.h<=0) return false;
    const float sx=gUiPresentW/512.f, sy=gUiPresentH/448.f;
    origin=ImVec2(gUiPresentX+v.x*sx,gUiPresentY+v.y*sy);w=v.w*sx;h=v.h*sy;
    return true;
}
extern "C" void Port_EsenciaHudBegin(void) {
    if (!getenv("BT3_ESENCIA_INTERFACE")) return;
    Port_EsenciaPauseClear();
    sEsenciaHudFrame.store(gGsFrame);
    sEsenciaClock.store(0);
    sEsenciaRoundCue.store(0);
    sEsenciaFinishCue.store(0);
    for (auto &prompt : sEsenciaCombatPrompt) prompt.store(0);
    for (auto &slot : sEsenciaCombo) for (auto &part : slot) part.store(0);
}
extern "C" void Port_EsenciaClock(int seconds, int offset, int pulse, int opponents) {
    const unsigned value = (unsigned)(ImClamp(seconds,-1,5999)+2);
    const unsigned view = value | ((unsigned)(ImClamp(offset,-224,0)+224)<<13)
                          | ((unsigned)ImClamp(pulse,0,255)<<21) | ((unsigned)(opponents != 0)<<29);
    sEsenciaClock.store(((uint64_t)gGsFrame<<32) | view);
}
static unsigned esencia_fresh_view(uint64_t sample) {
    return gGsFrame-(unsigned)(sample>>32) <= 6 ? (unsigned)sample : 0;
}
extern "C" void Port_EsenciaCombo(int slot, int kind, int value, int alpha, int pop) {
    if ((unsigned)slot>=6 || (unsigned)kind>=3) return;
    sEsenciaCombo[slot][kind].store((uint32_t)value | ((uint64_t)ImClamp(alpha,0,255)<<32)
                                  | ((uint64_t)ImClamp(pop,0,255)<<40));
}
extern "C" void Port_EsenciaRoundCue(int cue,int alpha) {
    sEsenciaRoundCue.store(((uint64_t)gGsFrame<<32) | (unsigned)cue | ((unsigned)ImClamp(alpha,0,255)<<8));
}
extern "C" int Port_EsenciaFinishCue(int cue,int alpha) {
    if (!getenv("BT3_ESENCIA_INTERFACE")) return 0;
    sEsenciaFinishCue.store(((uint64_t)gGsFrame<<32) | (unsigned)cue | ((unsigned)ImClamp(alpha,0,255)<<8));
    return 1;
}
extern "C" int Port_EsenciaCombatPrompt(int side,int kind,int alpha,int pulse,int actionHint) {
    if (!getenv("BT3_ESENCIA_INTERFACE") || (unsigned)side>=2) return 0;
    sEsenciaCombatPrompt[side].store((unsigned)kind | ((unsigned)ImClamp(alpha,0,255)<<8)
                                    | ((unsigned)ImClamp(pulse,0,255)<<16) | ((unsigned)ImClamp(actionHint,0,2)<<24));
    return 1;
}
static SDL_GPUTexture *esencia_combat_art(const char *name) {
    const char *dir=getenv("BT3_ESENCIA_COMBAT_ART");
    if (!dir || !*dir) return nullptr;
    char path[1024];
    if (snprintf(path,sizeof(path),"%s/%s.rgba",dir,name)>=(int)sizeof(path)) return nullptr;
    FILE *file=fopen(path,"rb");
    if (!file) return nullptr;
    uint32_t wh[2];
    if (fread(wh,4,2,file)!=2 || !wh[0] || !wh[1] || wh[0]>4096 || wh[1]>4096) {
        fclose(file); return nullptr;
    }
    const size_t bytes=(size_t)wh[0]*wh[1]*4;
    auto *rgba=(uint8_t *)SDL_malloc(bytes);
    bool valid=rgba && fread(rgba,1,bytes,file)==bytes && fgetc(file)==EOF;
    fclose(file);
    if (!valid) { SDL_free(rgba); return nullptr; }
    return Ui_Texture(rgba,wh[0],wh[1]);
}
static bool esencia_hud_active() {
    if (!getenv("BT3_ESENCIA_INTERFACE") || gUiPresentW<=0 || gUiPresentH<=0) return false;
    if (esencia_fresh_view(sEsenciaClock.load())) return true;
    if (esencia_fresh_view(sEsenciaRoundCue.load())>>8 || esencia_fresh_view(sEsenciaFinishCue.load())>>8) return true;
    for (auto &boost : sEsenciaBoost) if (esencia_fresh_view(boost.load())>>8) return true;
    {
        std::lock_guard<std::mutex> lock(sEsenciaTechniqueLock);
        for (const auto &side : sEsenciaTechNames)
            for (const auto &name : side)
                if (name.alpha && gGsFrame-name.frame<=2) return true;
    }
    if (gGsFrame-sEsenciaHudFrame.load()>6) return false;
    for (auto &p : sEsenciaCombatPrompt) if (p.load()>>8) return true;
    for (auto &slot : sEsenciaCombo) for (auto &part : slot) if (part.load()) return true;
    return false;
}

static void esencia_battle_hud() {
    ImDrawList *dl=ImGui::GetForegroundDrawList();
    ImFont *font=Ui_FontBold(); if (!font) font=ImGui::GetFont();
    const ImVec2 origin((float)gUiPresentX,(float)gUiPresentY);
    const float w=(float)gUiPresentW,h=(float)gUiPresentH,k=h/720.f;
    const bool es=Port_Setting("mod_language",1)==1;
    auto measure=[&](float size,const char *text) {return font->CalcTextSizeA(size,FLT_MAX,0,text).x;};
    auto outline=[&](const char *text,ImVec2 at,float size,float thickness,ImU32 color,int a) {
        static const ImVec2 points[]={{-1,0},{1,0},{0,-1},{0,1},
            {-.707f,-.707f},{.707f,-.707f},{-.707f,.707f},{.707f,.707f}};
        for (const auto &v:points) {
            dl->AddText(font,size,ImVec2(at.x+v.x*thickness,at.y+v.y*thickness),
                       IM_COL32(18,10,26,a*224/255),text);
        }
        dl->AddText(font,size,at,color,text);
    };
    const unsigned clock=esencia_fresh_view(sEsenciaClock.load());
    dl->PushClipRect(origin,ImVec2(origin.x+w,origin.y+h),true);
    if (clock) {
        const int value=(int)(clock&8191)-2;
        const float slide=((int)((clock>>13)&255)-224)*h/448.f;
        const int pulse=(clock>>21)&255;
        const bool opponents = (clock & (1u<<29)) != 0;
        const bool urgent=!opponents&&value>=0&&value<4, warning=!opponents&&value>=0&&value<10;
        const ImU32 tint=urgent?IM_COL32(255,145,157,255):warning?IM_COL32(255,207,120,255):IM_COL32(240,198,126,255);
        const float cx=origin.x+w*.5f, cy=origin.y+41*k+slide;
        const float halfWidth = (opponents ? 75 : 55)*k;
        const ImVec2 a(cx-halfWidth,cy-18*k), b(cx+halfWidth,cy+18*k);
        dl->AddRectFilled(ImVec2(a.x-2*k,a.y+k),ImVec2(b.x+2*k,b.y+2*k),IM_COL32(7,5,12,100),20*k);
        dl->AddRectFilled(a,b,IM_COL32(22,14,32,246),19*k);
        dl->AddRect(a,b,tint,19*k,ImMax(1.f,k));
        if (urgent) dl->AddLine(ImVec2(cx-22*k,cy+13*k),ImVec2(cx+22*k,cy+13*k),
                               IM_COL32(255,87,117,100+pulse/2),1.5f*k);
        if (opponents) {
            char text[48];
            const char *label = es ? (value == 1 ? "Rival" : "Rivales") :
                                     (value == 1 ? "Opponent" : "Opponents");
            snprintf(text, sizeof text, "%d  %s", value, label);
            const float fs = 26*k;
            dl->AddText(font,fs,ImVec2(cx-measure(fs,text)*.5f,cy-fs*.50f),tint,text);
        } else if (value < 0) {
            const float x=12*k,y=7*k;
            const ImVec2 m(cx,cy);
            dl->AddBezierCubic(m,ImVec2(cx-8*k,cy-13*k),ImVec2(cx-x-6*k,cy-y),ImVec2(cx-x,cy),tint,2.25f*k,12);
            dl->AddBezierCubic(ImVec2(cx-x,cy),ImVec2(cx-x-6*k,cy+y),ImVec2(cx-8*k,cy+13*k),m,tint,2.25f*k,12);
            dl->AddBezierCubic(m,ImVec2(cx+8*k,cy-13*k),ImVec2(cx+x+6*k,cy-y),ImVec2(cx+x,cy),tint,2.25f*k,12);
            dl->AddBezierCubic(ImVec2(cx+x,cy),ImVec2(cx+x+6*k,cy+y),ImVec2(cx+8*k,cy+13*k),m,tint,2.25f*k,12);
        } else {
            char text[20]; snprintf(text,sizeof(text),"%02d:%02d",value/60,value%60);
            const float size=25*k;
            dl->AddText(font,size,ImVec2(cx-measure(size,text)*.5f,cy-size*.50f),tint,text);
        }
    }
    const bool freshHud = gGsFrame-sEsenciaHudFrame.load()<=6;
    extern int Port_HudLayout(void);
    const float edge=Port_HudLayout()==2?ImMax(0.f,(w-h*4/3)*.5f):0.f;
    for (unsigned slot=0;freshHud && slot<6;++slot) {
        const uint64_t hit=sEsenciaCombo[slot][0].load(), damage=sEsenciaCombo[slot][1].load();
        const uint64_t first=sEsenciaCombo[slot][2].load();
        const int aHit=(hit>>32)&255, aDamage=(damage>>32)&255, aFirst=(first>>32)&255;
        const bool right=slot==1, part=slot>=2;
        if (!(aHit || aDamage || aFirst)) continue;
        const float s=part?k*.63f:k;
        const float x=part?origin.x+(slot&1?w*.5f:edge)+32*s:
                      right?origin.x+w-edge-181*s:origin.x+edge+42*s;
        float y=origin.y+(part?99*s:217*s);
        if (slot>=4) y+=h*.5f;
        auto metric=[&](uint64_t packed,int opacity,const char *label,bool large,float dx,float dy) {
            char number[24]; snprintf(number,sizeof(number),"%u",(unsigned)packed);
            const float available=(large?85:98)*s;
            float size=(large?30.f:24.f)*s*(1.f+((packed>>40)&255)*.00024f);
            size*=ImMin(1.f,available/ImMax(1.f,measure(size,number)));
            const float labelSize=13*s, gap=9*s;
            const float mark=measure(size,number);
            const float base=right?x+(large?23.f:15.f)*s:x+dx*s;
            outline(number,ImVec2(base,y+dy*s),size,ImMax(1.2f,1.7f*s),
                    large?IM_COL32(255,222,158,opacity):IM_COL32(252,244,234,opacity),opacity);
            outline(label,ImVec2(base+mark+gap,y+(dy+7)*s),labelSize,ImMax(1.f,1.15f*s),
                    IM_COL32(235,208,244,opacity),opacity);
        };
        if (aFirst && (unsigned)first == 3) {
            const char *label = es ? "¡MEJORADA!" : "BOOSTED!";
            const float fs = 19*s, labelWidth = measure(fs,label);
            const float tx = right ? origin.x+w-edge-42*s-labelWidth : x;
            const float ty = origin.y+h*.915f;
            dl->AddRectFilled(ImVec2(tx-8*s,ty-5*s),ImVec2(tx+labelWidth+8*s,ty+23*s),
                              IM_COL32(23,14,32,aFirst*9/10),5*s);
            outline(label,ImVec2(tx,ty),fs,ImMax(1.f,s),IM_COL32(255,206,124,aFirst),aFirst);
        } else if (aFirst) {
            const char *label=(uint32_t)first==2?(es?"CONTRA":"COUNTER"):
                (es?"PRIMER GOLPE":"FIRST HIT");
            const float fontSize=22*s;
            const float px=right?x+10*s:x;
            outline(label,ImVec2(px,y-31*s),fontSize,ImMax(1.1f,1.6f*s),
                    IM_COL32(255,206,124,aFirst),aFirst);
            dl->AddLine(ImVec2(px,y-6*s),ImVec2(px+measure(fontSize,label),y-6*s),
                        IM_COL32(207,133,242,aFirst*2/3),ImMax(1.f,s));
        }
        if (aHit) metric(hit,aHit,es?"GOLPES":"HITS",true,13,3);
        if (aDamage) {
            const ImVec2 center(x+(right?2.f:15.f)*s,y+62*s);
            const ImVec2 outlinePts[]={
                ImVec2(-10,-3),ImVec2(-5,-3),ImVec2(-5,-7),ImVec2(9,-7),
                ImVec2(12,-4),ImVec2(12,2),ImVec2(6,7),ImVec2(-9,7),ImVec2(-11,4)
            };
            ImVec2 pts[IM_ARRAYSIZE(outlinePts)];
            for(int i=0;i<IM_ARRAYSIZE(pts);++i)
                pts[i]=ImVec2(center.x+outlinePts[i].x*s,center.y+outlinePts[i].y*s);
            dl->AddConcavePolyFilled(pts,IM_ARRAYSIZE(pts),IM_COL32(219,133,76,aDamage));
            dl->AddPolyline(pts,IM_ARRAYSIZE(pts),IM_COL32(39,20,26,aDamage),ImMax(1.f,1.8f*s),ImDrawFlags_Closed);
            for(int i=0;i<3;++i){
                const float nx=center.x+(-2+4*i)*s;
                dl->AddLine(ImVec2(nx,center.y-5*s),ImVec2(nx,center.y-.5f*s),
                            IM_COL32(111,55,49,aDamage),ImMax(1.f,s));
            }
            dl->AddLine(ImVec2(center.x-6*s,center.y+3*s),ImVec2(center.x+5*s,center.y+3*s),
                        IM_COL32(255,194,126,aDamage),ImMax(1.f,s));
            if (aDamage) metric(damage,aDamage,es?"DA\xC3\x91O":"DAMAGE",false,39,49);
        }
    }
    const unsigned finish=esencia_fresh_view(sEsenciaFinishCue.load());
    const unsigned cue=esencia_fresh_view(sEsenciaRoundCue.load());
    const int finishAlpha=(finish>>8)&255;
    const int opacity=finishAlpha?finishAlpha:(cue>>8)&255;
    if (opacity) {
        const unsigned id=finishAlpha?(finish&255):0;
        const bool fight=!id && (cue&255)==2;
        const bool lower=id==6||id==7;
        const char *title=id==7?(es?"PIERDE":"DEFEAT"):id==6?(es?"VICTORIA":"VICTORY"):
            id==3?(es?"PERFECTO":"PERFECT"):id?"K.O.":
            fight?(es?"LUCHA":"FIGHT"):(es?"PREPÁRATE":"READY");
        const float fs=(fight?46.f:lower?38.f:42.f)*k;
        const float cx=origin.x+w*.5f, cy=origin.y+h*(lower?.785f:.45f);
        const float width=measure(fs,title);
        const float span=ImMin(w*.26f,ImMax(35*k,width*.41f));
        const ImVec2 a(cx-span,cy+fs*.55f), b(cx+span,cy+fs*.55f+2.7f*k);
        static SDL_GPUTexture *plate=esencia_combat_art("marco-anuncio");
        if (plate) {
            dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)plate),a,b,ImVec2(.09f,.021f),ImVec2(.91f,.079f),
                         IM_COL32(255,255,255,opacity*4/5));
        } else {
            dl->AddLine(a,ImVec2(b.x,a.y),IM_COL32(230,181,99,opacity*4/5),1.6f*k);
        }
        static SDL_GPUTexture *letters=esencia_combat_art("avisos-animados");
        if (letters) {
            // First column holds the type and the other four hold independent lightning phases.
            const int row=(id==7?5:id==6?4:id==3?3:id?2:fight?1:0)+(es?0:6);
            const float halfW=fs*2.5f, halfH=fs*.575f;
            const float phase=(gGsFrame%32)*.125f;
            const int frame=(int)phase;
            const float mix=phase-frame;
            auto layer=[&](int col,int alpha){
                dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)letters),
                    ImVec2(cx-halfW,cy-halfH),ImVec2(cx+halfW,cy+halfH),
                    ImVec2((col+.002f)/5,(row+.004f)/12),ImVec2((col+.998f)/5,(row+.996f)/12),
                    IM_COL32(255,255,255,alpha));
            };
            layer(0,opacity);
            layer(1+frame,(int)(opacity*(1-mix)));
            layer(1+(frame+1)%4,(int)(opacity*mix));
        } else {
            outline(title,ImVec2(cx-width*.5f,cy-fs*.53f),fs,ImMax(1.f,1.45f*k),
                    fight||id==3?IM_COL32(251,219,153,opacity):IM_COL32(247,237,230,opacity),opacity);
        }
    }
    EsenciaTechniqueName names[2][2];
    {
        std::lock_guard<std::mutex> lock(sEsenciaTechniqueLock);
        memcpy(names,sEsenciaTechNames,sizeof names);
    }
    for (int side=0; side<2; ++side) {
        const float inset = edge+42*k;
        const float x = origin.x+(side?w-inset:inset);
        for (const auto &name : names[side]) {
            if (!name.alpha || gGsFrame-name.frame>2) continue;
            const float width = w*.39f;
            float fs = 26*k;
            fs *= ImMin(1.f,width/ImMax(1.f,measure(fs,name.text)));
            const float tw = measure(fs,name.text);
            const float ax = side ? x-tw : x;
            const float y = origin.y + ImClamp(name.y/448.f,.06f,.84f)*h;
            const float age = (float)(gGsFrame-name.started)/60.f;
            const bool animated = Port_Setting("mod_title_motion",1) != 0;
            const float flare = animated ? ImClamp(1.f-age/.48f,0.f,1.f) : 0.f;
            const float lift = 5.f*k*flare;
            const ImVec2 at(ax,y+lift);
            if (flare>0.f) {
                const float sweep = side ? ax+tw*flare : ax+tw*(1.f-flare);
                const float radial = (13+14*flare)*k;
                dl->PushClipRect(ImVec2(ax-10*k,y-9*k),ImVec2(ax+tw+10*k,y+fs+13*k),true);
                for (int branch=0;branch<3;++branch) {
                    const float dir = branch==1 ? -1.f : 1.f;
                    const float cy = y+(5+branch*7)*k;
                    const ImVec2 arc[] = {
                        ImVec2(sweep-radial,cy+dir*4*k),
                        ImVec2(sweep-radial*.42f,cy-dir*3*k),
                        ImVec2(sweep+radial*.15f,cy+dir*2*k),
                        ImVec2(sweep+radial,cy-dir*5*k)
                    };
                    dl->AddPolyline(arc,4,IM_COL32(91,151,255,(int)(name.alpha*.28f*flare)),0,3*k);
                    dl->AddPolyline(arc,4,IM_COL32(209,235,255,(int)(name.alpha*.82f*flare)),0,ImMax(1.f,k));
                }
                dl->PopClipRect();
            }
            outline(name.text,at,fs,ImMax(1.f,k),IM_COL32(247,228,184,name.alpha),name.alpha);
            if (flare>0.f) {
                const float sweep = side ? ax+tw*flare : ax+tw*(1.f-flare);
                dl->PushClipRect(ImVec2(sweep-8*k,y),ImVec2(sweep+8*k,y+fs+lift+2*k),true);
                dl->AddText(font,fs,at,IM_COL32(246,250,255,(int)(name.alpha*flare)),name.text);
                dl->PopClipRect();
            }
        }
        const unsigned boost = esencia_fresh_view(sEsenciaBoost[side].load());
        const int alpha = (boost>>8)&255;
        if (alpha) {
            static const int glyphs[] = {MP_TRIANGLE, MP_SQUARE, MP_CIRCLE, MP_CROSS};
            ImVec2 po=origin; float pw=w, ph=h;
            const bool part=esencia_part(side,po,pw,ph);
            const int count=(boost>>4)&7;
            const float in=part?30*k:inset;
            ImVec2 c(po.x+(side&&!part?pw-in-16*k:in+16*k),po.y+ph*.845f);
            if (count>1 && gGsFrame-sEsenciaRowFrame[side].load()<=6) { /* (direction, +, button; the last one is drawn as ever) */
                const unsigned icons=sEsenciaRow[side].load();
                if (side && !part) c.x-=(count-1)*30*k;
                for (int i=0;i<count-1;++i,c.x+=30*k) {
                    const int id=(icons>>(i*8))&255;
                    static const int arrows[]={MP_UP,MP_DOWN,MP_LEFT,MP_RIGHT};
                    if (id==0x20) {
                        const ImU32 plus=IM_COL32(249,212,132,alpha);
                        dl->AddLine(ImVec2(c.x-6*k,c.y),ImVec2(c.x+6*k,c.y),plus,2.4f*k);
                        dl->AddLine(ImVec2(c.x,c.y-6*k),ImVec2(c.x,c.y+6*k),plus,2.4f*k);
                    } else {
                        dl->AddRectFilled(ImVec2(c.x-15*k,c.y-15*k),ImVec2(c.x+15*k,c.y+15*k),IM_COL32(23,14,32,alpha),6*k);
                        dl->AddRect(ImVec2(c.x-15*k,c.y-15*k),ImVec2(c.x+15*k,c.y+15*k),IM_COL32(249,212,132,alpha),6*k,ImMax(1.f,k));
                        mod_pad_glyph(dl,id<4?glyphs[id]:arrows[id&3],c,k);
                    }
                }
            }
            const ImVec2 a(c.x-16*k,c.y-16*k), b(c.x+16*k,c.y+16*k);
            dl->AddRectFilled(a,b,IM_COL32(23,14,32,alpha),6*k);
            dl->AddRect(a,b,IM_COL32(249,212,132,alpha),6*k,ImMax(1.f,k));
            mod_pad_glyph(dl,glyphs[boost&3],c,(boost&(1u<<16))?1.1f*k:k);
            const char *hint = es ? "Mejorar" : "Boost";
            const float fs = 15*k, tw = measure(fs,hint);
            const float hx = side && !part && count<=1 ? c.x-23*k-tw : side && !part ? c.x-(count-1)*30*k-23*k-tw : c.x+23*k;
            outline(hint,ImVec2(hx,c.y-8*k),fs,1.1f*k,IM_COL32(255,226,168,alpha),alpha);
        }
    }
    for (int side=0;freshHud && side<2;++side) {
        const unsigned prompt=sEsenciaCombatPrompt[side].load();
        const int alpha=(prompt>>8)&255, kind=prompt&255;
        if (!alpha) continue;
        const float inset=edge+86*k;
        ImVec2 po=origin; float pw=w, ph=h;
        const bool part=esencia_part(side,po,pw,ph); /* round 169 */
        const ImVec2 c(part?po.x+pw*.5f:po.x+(side?pw-inset:inset),po.y+ph*(part?.78f:.85f));
        const unsigned hint=(prompt>>24)&3;
        const bool mash=hint==1, tap=hint==2;
        const float pulse=((prompt>>16)&255)/255.f;
        const float press=mash?1.f-.19f*pulse:tap?1.f+.12f*(1.f-alpha/255.f):1.f;
        const float r=17*k*press;
        const ImU32 gold=IM_COL32(232,181,92,alpha);
        if (mash) {
            // The oscillation comes from the original prompt ramp and freezes with the battle.
            ImVec2 points[16];
            for (int i=0;i<16;++i) {
                const float angle=i*IM_PI/8;
                const float radius=(i%2==0?25.f+7*pulse:18.f+2*pulse)*k;
                points[i]=ImVec2(c.x+cosf(angle)*radius,c.y+sinf(angle)*radius);
            }
            for(int i=0;i<8;++i) {
                const ImVec2 tip=points[i*2];
                const float dx=tip.x-c.x,dy=tip.y-c.y;
                const ImVec2 a(c.x+dx*.7f,c.y+dy*.7f);
                const ImVec2 b(c.x+dx*.88f-dy*.08f,c.y+dy*.88f+dx*.08f);
                const ImVec2 e(c.x+dx*(1.04f+.09f*pulse),c.y+dy*(1.04f+.09f*pulse));
                dl->AddBezierCubic(a,tip,b,e,IM_COL32(255,166,56,alpha/4),ImMax(1.f,3.5f*k),6);
            }
            dl->AddPolyline(points,16,IM_COL32(252,181,76,alpha/4),4*k,ImDrawFlags_Closed);
            dl->AddPolyline(points,16,IM_COL32(255,215,133,alpha*(140+(int)(100*pulse))/255),
                            ImMax(1.f,1.25f*k),ImDrawFlags_Closed);
        }
        const ImVec2 a(c.x-r,c.y-r), b(c.x+r,c.y+r);
        dl->AddRectFilled(a,b,IM_COL32(12,14,18,alpha),6*k);
        dl->AddRect(a,b,gold,6*k,ImMax(1.f,k));
        static const ImU32 buttonColors[]={
            IM_COL32(105,223,164,0), IM_COL32(240,146,214,0),
            IM_COL32(255,125,133,0), IM_COL32(137,184,255,0)
        };
        const ImU32 symbol=kind==12?gold:buttonColors[kind&3]|((ImU32)alpha<<24);
        const float q=7*k*press, stroke=ImMax(1.4f,2.f*k);
        if (kind==12) {
            dl->PathArcTo(c,12*k,-2.45f,2.27f,24);
            dl->PathStroke(gold,0,stroke);
            dl->AddTriangleFilled(ImVec2(c.x-12*k,c.y-11*k),ImVec2(c.x-4*k,c.y-13*k),ImVec2(c.x-7*k,c.y-5*k),gold);
            dl->AddCircleFilled(c,3.2f*k,gold,18);
        } else switch (kind&3) {
            case 0: dl->AddTriangle(ImVec2(c.x,c.y-q),ImVec2(c.x+q,c.y+q),ImVec2(c.x-q,c.y+q),symbol,stroke); break;
            case 1: dl->AddRect(ImVec2(c.x-q,c.y-q),ImVec2(c.x+q,c.y+q),symbol,1*k,0,stroke); break;
            case 2: dl->AddCircle(c,q,symbol,24,stroke); break;
            case 3:
                dl->AddLine(ImVec2(c.x-q,c.y-q),ImVec2(c.x+q,c.y+q),symbol,stroke);
                dl->AddLine(ImVec2(c.x+q,c.y-q),ImVec2(c.x-q,c.y+q),symbol,stroke);
                break;
        }
        const char *instruction=mash?(es?"Pulsa rápido":"Press repeatedly"):
            tap?(es?"Pulsa":"Press"):
            kind==12?(es?"Gira":"Rotate"):
            kind>=8?(es?"Suelta":"Release"):kind>=4?(es?"Mantén":"Hold"):nullptr;
        if (instruction) {
            const float fs=14*k;
            outline(instruction,ImVec2(c.x-measure(fs,instruction)*.5f,c.y+(mash?32.f:21.f)*k),fs,1.15f*k,gold,alpha);
        }
    }
    dl->PopClipRect();
}
