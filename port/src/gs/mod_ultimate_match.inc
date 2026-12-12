struct UltimateMatch {
    int mode;
    UltimateMatchRoster teams[2];
    unsigned serial;
};
static UltimateMatch sUltimateMatch{};

extern "C" void Port_UltimateMatch(int mode, const UltimateMatchRoster *teams) {
    std::lock_guard<std::mutex> lock(sUltimateDeckListLock);
    sUltimateMatch.mode = mode;
    if (teams) {
        sUltimateMatch.teams[0] = teams[0];
        sUltimateMatch.teams[1] = teams[1];
    }
    ++sUltimateMatch.serial;
}

static int ultimate_match_columns(int count) {
    return count <= 4 ? count : (count+1)/2;
}

static bool ultimate_match_draw(bool ready) {
    UltimateMatch match;
    {
        std::lock_guard<std::mutex> lock(sUltimateDeckListLock);
        match = sUltimateMatch;
    }
    if (!match.mode || !match.teams[0].count || !match.teams[1].count) return false;

    static unsigned serial;
    static double started;
    if (serial != match.serial) {
        serial = match.serial;
        started = ImGui::GetTime();
    }
    const auto size = ImGui::GetIO().DisplaySize;
    const float k = size.y / 720.f;
    const bool motion = Port_Setting("mod_title_motion",1) != 0;
    const bool es = Port_Setting("mod_language",1) == 1;
    const double t = ImGui::GetTime();
    const float elapsed = (float)(t-started);
    auto entrance = [&](float delay) {
        const float p = motion ? ImClamp((elapsed-delay)*2.8f,0.f,1.f) : 1.f;
        return 1.f-(1.f-p)*(1.f-p)*(1.f-p);
    };
    auto *d = ImGui::GetBackgroundDrawList();
    ImFont *font = Ui_FontBold();
    if (!font) font = ImGui::GetFont();
    const float scale = ImMax(size.x/1983.f,size.y/793.f);
    const ImVec2 lo((size.x-1983*scale)*.5f,(size.y-793*scale)*.55f);
    auto place = [&](float x,float y){return ImVec2(lo.x+x*scale,lo.y+y*scale);};
    static auto *lab = esencia_title_tex("m100-lab");
    d->AddRectFilled(ImVec2(0,0),size,IM_COL32(21,27,43,255));
    if (lab) d->AddImage(ImTextureRef((ImTextureID)(intptr_t)lab),lo,place(1983,793));
    d->AddRectFilled(ImVec2(0,0),size,IM_COL32(12,18,31,170));
    ultimate_lab_lights(d,place,scale,t,motion);

    const float content = ImMin(size.x-60*k,1220*k), left = (size.x-content)*.5f;
    const float centreGap = 92*k, available = content-centreGap;
    const int playerCols = ultimate_match_columns(match.teams[0].count);
    const int rivalCols = ultimate_match_columns(match.teams[1].count);
    const float playerShare = ImClamp((float)playerCols/(playerCols+rivalCols),.28f,.72f);
    const float widths[2] = {available*playerShare, available*(1.f-playerShare)};
    const float origins[2] = {left, left+widths[0]+centreGap};
    const float middle = left+widths[0]+centreGap*.5f;
    const float gap = 10*k, areaHeight = 452*k;
    const ImU32 edges[2] = {IM_COL32(104,207,255,255), IM_COL32(255,155,107,255)};
    for (int side=0;side<2;++side) {
        const auto &team = match.teams[side];
        const int cols = ultimate_match_columns(team.count);
        const int rows = (team.count+cols-1)/cols;
        const float cardWidth = ImMin(370*k,(widths[side]-(cols-1)*gap)/cols);
        const float cardHeight = (areaHeight-(rows-1)*gap)/rows;
        const float direction = side ? 1.f : -1.f;
        for (int i=0;i<team.count;++i) {
            const int row = i/cols, col = i%cols, perRow = ImMin(cols,team.count-row*cols);
            const float rowWidth = perRow*cardWidth+(perRow-1)*gap;
            const float x = origins[side]+(widths[side]-rowWidth)*.5f+col*(cardWidth+gap);
            const float shift = direction*(1.f-entrance(.035f*i))*size.x*.34f;
            ultimate_match_card(d,font,ImVec2(x+shift,122*k+row*(cardHeight+gap)),
                                cardWidth,cardHeight,k,team.ids[i],team.costumes[i],edges[side]);
        }
    }
    const char *caption = match.mode == 30 ? (es ? "Combate de circuitos" : "Course battle") :
                                             (es ? "Misión 100" : "Mission 100");
    const float titleWidth = font->CalcTextSizeA(32*k,FLT_MAX,0,caption).x;
    ub_text(d,font,32*k,ImVec2((size.x-titleWidth)*.5f,52*k),size.x*.75f,ubGold,caption);
    ub_impact(d,font,ImVec2(middle,348*k),90*k,.66f*k,"VS",true,elapsed,motion);
    if (ready) {
        const ModPadHint hint={MP_START,es?"Iniciar combate":"Start battle"};
        mod_pad_hints(d,ImVec2(size.x*.5f-100*k,620*k),240*k,k,&hint,1,23);
    } else {
        const char *label = es ? "Cargando combate" : "Loading battle";
        const float w = font->CalcTextSizeA(21*k,FLT_MAX,0,label).x;
        ub_text(d,font,21*k,ImVec2((size.x-w)*.5f,620*k),size.x*.75f,ubMuted,label);
    }
    return true;
}
