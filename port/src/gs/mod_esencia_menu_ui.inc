#include "mod_esencia_weather_ui.inc"
#include "mod_esencia_bardock_ui.inc"

static bool esencia_menu_weather_visible() {
    const int page=sModMenuView.load(std::memory_order_acquire)&255;
    return page && page!=MM_SCENARIOS && page!=MM_CHALLENGES && page!=MM_STORY &&
           page!=MM_STORY_RESULT && page!=MM_STORY_SAGAS && page!=MM_ACHIEVEMENTS;
}

static bool esencia_menu_backdrop(ImDrawList *dl, ImVec2 size, bool evolution=false, ImVec2 *head=nullptr) {
    if (!getenv("BT3_ESENCIA_INTERFACE")) return false;
    static SDL_GPUTexture *scene = mod_menu_art("esencia-main");
    static SDL_GPUTexture *fog = esencia_title_tex("bruma");
    if (!scene) { esencia_weather_stop(); return false; }

    const double now=ImGui::GetTime();
    const bool motion = Port_Setting("mod_title_motion", 1) != 0;
    if (motion && sEsenciaWeatherStart<0.) {
        sEsenciaWeatherStart=now;
        if (getenv("BT3_SND_VERBOSE")) fprintf(stderr,"esencia weather: rain\n");
    } else if (!motion) esencia_weather_stop();
    const float t = motion?(float)(now-sEsenciaWeatherStart):0.f;
    constexpr float imageRatio = 1672.f / 941.f;
    const float screenRatio = size.x / size.y;
    const float zoom = motion ? .94f + .008f * sinf(t * .29f) : 1.f;
    const float u = ImMin(1.f, screenRatio / imageRatio) * zoom;
    const float v = ImMin(1.f, imageRatio / screenRatio) * zoom;
    const float dx = motion ? .012f * sinf(t * .19f) : 0.f;
    auto point = [&](float x, float y) { return ImVec2(x * size.x, y * size.y); };
    auto texture = [](SDL_GPUTexture *tex) { return ImTextureRef((ImTextureID)(intptr_t)tex); };
    // Keep the foreground terrain visible in an ultrawide crop.
    const float centerY=ImClamp(.780f-.325f*v,.5f,1.f-v*.5f);
    float cameraX=dx;
    if(evolution)
        cameraX=ImClamp(dx+ImMax(0.f,imageRatio-screenRatio)*.17f,-(1-u)*.5f,(1-u)*.5f);
    const ImVec2 uv0((1-u)*.5f+cameraX, centerY-v*.5f), uv1((1+u)*.5f+cameraX, centerY+v*.5f);
    dl->AddImage(texture(scene), point(0, 0), size, uv0, uv1);
    esencia_bardock_draw(dl,size,uv0,uv1,t,motion,head);
    if (motion) {
        esencia_weather_play(t);
        if (fog) {
            const float drift = fmodf(t * .016f, 1.f);
            for (int i = -1; i <= 0; ++i) {
                dl->AddImage(texture(fog), point(i+drift, .19f), point(i+drift+1, .78f),
                             ImVec2(0,0), ImVec2(1,1), IM_COL32(152,114,185,65));
            }
        }
        for (int i = 0; i < 126; ++i) {
            const float fall = fmodf(t*(.58f+(i%11)*.063f)+i*.618034f,1.f);
            const float base=(float)(i*139%283)/283.f;
            const float x=fmodf(base+1.08f-.13f*fall+.014f*sinf(t*1.31f+i*.33f),1.f);
            const float len=.024f+(i%8)*.0035f;
            const int alpha=(int)((23.f+53.f*x)*sinf(fall*3.141593f));
            dl->AddLine(point(x,fall),point(x-.010f,fall+len),IM_COL32(205,178,243,alpha),
                        ImMax(.8f,size.y*.0013f));
        }
        const int cycle=(int)(t/kEsenciaStormCycle);
        const float pos=cycle%2?.13f:0.f;
        const float strike = (fmodf(t,kEsenciaStormCycle)-kEsenciaLightningAt)/.52f;
        if (strike >= 0.f && strike < 1.f) {
            const ImVec2 bolt[] = {point(.70f+pos,.064f),point(.683f+pos,.143f),point(.709f+pos,.177f),
                point(.681f+pos,.219f),point(.684f+pos,.258f),point(.658f+pos,.338f)};
            const ImVec2 branch[] = {bolt[2],point(.736f+pos,.214f),point(.724f+pos,.267f)};
            const float light=sinf(strike*3.141593f);
            const int peak = (int)(218.f*light*(.57f+.43f*sinf(strike*17.f)*sinf(strike*17.f)));
            esencia_glow(dl,point(.687f+pos,.19f),size.y*.25f,147,105,214,(int)(8*light));
            dl->AddPolyline(bolt, IM_ARRAYSIZE(bolt), IM_COL32(145,85,224,peak/3), 5.f, 0);
            dl->AddPolyline(branch, IM_ARRAYSIZE(branch), IM_COL32(204,170,255,peak/2), 1.2f, 0);
            dl->AddPolyline(bolt, IM_ARRAYSIZE(bolt), IM_COL32(232,209,255,peak), 1.45f, 0);
        }
    }
    dl->AddRectFilledMultiColor(point(0,0),point(.77f,1),IM_COL32(12,8,18,220),
        IM_COL32(12,8,18,0),IM_COL32(12,8,18,0),IM_COL32(12,8,18,220));
    dl->AddRectFilledMultiColor(point(0,.77f),size,IM_COL32(9,6,14,0),IM_COL32(9,6,14,0),
        IM_COL32(9,6,14,230),IM_COL32(9,6,14,230));
    return true;
}

static void esencia_menu_card(ImDrawList *dl, float x, float y, float w, float h, float k, bool selected) {
    const ImVec2 a(x,y), b(x+w,y+h);
    dl->AddRectFilled(a,b,selected?IM_COL32(48,24,64,248):IM_COL32(16,11,24,224),5*k);
    dl->AddRect(a,b,selected?IM_COL32(221,171,87,232):IM_COL32(140,103,169,105),5*k,ImMax(1.f,k));
    if (selected) {
        const float cx=x+w-12*k, cy=y+11*k, s=3.1f*k;
        dl->AddQuadFilled(ImVec2(cx,cy-s),ImVec2(cx+s,cy),ImVec2(cx,cy+s),ImVec2(cx-s,cy),
                          IM_COL32(240,190,103,255));
    }
}
