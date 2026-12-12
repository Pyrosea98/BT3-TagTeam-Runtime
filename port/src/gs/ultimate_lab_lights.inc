template<class Point>
static void ultimate_lab_lights(ImDrawList *d, const Point &point, float scale, double t, bool motion) {
    const int lamps[][2] = {{815,154},{1179,177},{1603,255},{1388,138},{1654,45}};
    for (int i = 0; i < IM_ARRAYSIZE(lamps); ++i) {
        const float cycle = motion ? (float)fmod(t*(.69 + .13*i)+i*.319,1.) : .66f;
        const float dipped = cycle < .048f || (cycle > .12f && cycle < .153f) ? .18f : 1.f;
        const float intensity = dipped * (motion ? .83f + .17f*sinf((float)t*9.3f+i*2.4f) : .9f);
        const ImVec2 center = point(lamps[i][0],lamps[i][1]);
        d->AddEllipseFilled(center, ImVec2(25*scale,9*scale), IM_COL32(24,17,18,(int)(151*(1-intensity))));
        d->AddEllipseFilled(center, ImVec2(44*scale,16*scale), IM_COL32(255,170,59,(int)(60*intensity)));
        d->AddEllipseFilled(center, ImVec2(22*scale,7*scale), IM_COL32(255,214,133,(int)(161*intensity)));
    }
    const int leds[][2] = {{1361,329},{1474,347},{1628,372},{1739,364}};
    for (int i=0; i<IM_ARRAYSIZE(leds); ++i) {
        const auto center = point(leds[i][0],leds[i][1]);
        const int alpha = motion && sinf((float)t*(4.3f+i)+i) < -.63f ? 34 : 202;
        d->AddRectFilled(ImVec2(center.x-4*scale,center.y-2*scale),
                         ImVec2(center.x+4*scale,center.y+2*scale),IM_COL32(255,209,93,alpha),scale);
    }
}
