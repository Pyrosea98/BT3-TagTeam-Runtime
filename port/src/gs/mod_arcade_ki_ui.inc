extern "C" int gPortMusicPercent, gPortVoicePercent;
struct ArcadeClip {
    SDL_AudioStream *stream{};
    Uint8 *pcm{};
    Uint32 bytes{};
    bool tried{};
};

struct ArcadeTrack {
    SDL_AudioStream *stream{};
    FILE *file{};
    long start{};
    Uint32 bytes{},cursor{};
    bool tried{};
};
static ArcadeTrack sArcadeTracks[6];
static ArcadeClip sArcadeCharge, sArcadeFormCue, sArcadeVoice, sArcadeThunder;
static ArcadeClip sDanceVoice[2][3], sDanceBeat, sDanceHit, sDanceMiss;
static ArcadeClip sShooterShot, sShooterBlast, sShooterEnemy, sShooterGiant, sShooterHurt;
static ArcadeClip sChallengeHit, sChallengeMiss, sChallengeDash, sChallengeCatch, sChallengeSwap, sChallengeSword;
static std::atomic<bool> sArcadeMusicReady{false};
static bool sArcadeAudioLive;

static void arcade_asset_path(char (&path)[1400], const char *name, const char *extension) {
    const char *directory = getenv("BT3_ARCADE_ASSETS");
    if (directory && *directory)
        snprintf(path, sizeof(path), "%s/%s.%s", directory, name, extension);
    else
        snprintf(path, sizeof(path), "%s/tagteam-ui/arcade/%s.%s", Port_FileRoot(), name, extension);
}

static bool arcade_clip_open(ArcadeClip &clip, const char *name) {
    if (clip.stream) return true;
    const auto device = Port_AudioDevice();
    if (!device || clip.tried) return false;
    clip.tried = true;
    char path[1400];
    arcade_asset_path(path, name, "wav");
    SDL_AudioSpec spec{};
    if (!SDL_LoadWAV(path, &spec, &clip.pcm, &clip.bytes) || !clip.bytes) return false;
    clip.stream = SDL_CreateAudioStream(&spec, nullptr);
    if (clip.stream && SDL_BindAudioStream(device, clip.stream)) return true;
    if (clip.stream) SDL_DestroyAudioStream(clip.stream);
    SDL_free(clip.pcm);
    clip.stream = nullptr;
    clip.pcm = nullptr;
    return false;
}

static void arcade_cue(ArcadeClip &clip, const char *name, float gain) {
    if (!arcade_clip_open(clip, name) || gain <= 0.f) return;
    SDL_SetAudioStreamGain(clip.stream, gain);
    SDL_ClearAudioStream(clip.stream);
    if (SDL_PutAudioStreamData(clip.stream,clip.pcm,(int)clip.bytes) && getenv("BT3_SND_VERBOSE"))
        fprintf(stderr,"arcade: cue %s (%u PCM bytes)\n",name,clip.bytes);
    SDL_FlushAudioStream(clip.stream);
}

static void arcade_audio_stop() {
    sArcadeAudioLive = false;
    sArcadeMusicReady.store(false, std::memory_order_release);
    for (auto &track : sArcadeTracks) {
        if (track.stream) SDL_ClearAudioStream(track.stream);
        track.cursor = 0;
    }
    for (auto &voices : sDanceVoice) for (auto &voice : voices)
        if (voice.stream) SDL_ClearAudioStream(voice.stream);
    for (auto *clip : {&sArcadeCharge, &sArcadeFormCue, &sArcadeVoice, &sArcadeThunder,
                      &sDanceBeat, &sDanceHit, &sDanceMiss, &sShooterShot, &sShooterBlast, &sShooterEnemy, &sShooterGiant, &sShooterHurt,
                      &sChallengeHit, &sChallengeMiss, &sChallengeDash, &sChallengeCatch, &sChallengeSwap, &sChallengeSword}) {
        if (clip->stream) SDL_ClearAudioStream(clip->stream);
    }

}

static bool arcade_track_open(ArcadeTrack &track,const char *name) {
    if(track.stream)return true;
    const auto device=Port_AudioDevice();
    if(!device||track.tried)return false;
    track.tried=true;
    char path[1400];
    arcade_asset_path(path,name,"wav");
    FILE *file=fopen(path,"rb");
    if(!file)return false;
    const auto little16=[](const unsigned char *p){return (unsigned)p[0]|((unsigned)p[1]<<8);};
    const auto little32=[&](const unsigned char *p){return little16(p)|(little16(p+2)<<16);};
    unsigned char header[12];
    SDL_AudioSpec spec{};
    if(fread(header,1,sizeof(header),file)==sizeof(header)&&
        memcmp(header,"RIFF",4)==0&&memcmp(header+8,"WAVE",4)==0){
        unsigned char chunk[8];
        while(fread(chunk,1,sizeof(chunk),file)==sizeof(chunk)){
            const Uint32 size=little32(chunk+4);
            if(size>0x7ffffff0u)break;
            if(memcmp(chunk,"fmt ",4)==0 && size>=16){
                unsigned char format[16];
                if(fread(format,1,sizeof(format),file)!=sizeof(format))break;
                const unsigned rate=little32(format+4),channels=little16(format+2);
                if(little16(format)!=1||little16(format+14)!=16||rate<8000||rate>96000||!channels||channels>2)break;
                spec.format=SDL_AUDIO_S16LE;
                spec.channels=(int)channels;
                spec.freq=(int)rate;
                if(fseek(file,(long)(size-16+(size&1)),SEEK_CUR))break;
            }else if(memcmp(chunk,"data",4)==0&&spec.freq&&size&&size%(2*spec.channels)==0){
                track.start=ftell(file);
                track.bytes=size;
                if(track.start<0)break;
                track.stream=SDL_CreateAudioStream(&spec,nullptr);
                if(track.stream&&SDL_BindAudioStream(device,track.stream)){
                    track.file=file;
                    return true;
                }
                if(track.stream)SDL_DestroyAudioStream(track.stream);
                track.stream=nullptr;
                break;
            }else if(fseek(file,(long)(size+(size&1)),SEEK_CUR))break;
        }
    }
    fclose(file);
    return false;
}

static void arcade_music(ArcadeTrack &track, const char *name) {
    if (!arcade_track_open(track,name)) return;
    SDL_SetAudioStreamGain(track.stream,.63f*ImClamp(gPortMusicPercent,0,100)/100.f);
    const int queued=SDL_GetAudioStreamQueued(track.stream);
    if(queued<0||queued>=24576)return;
    unsigned char data[32768];
    const unsigned count=ImMin((unsigned)sizeof(data),track.bytes-track.cursor);
    if(fseek(track.file,track.start+(long)track.cursor,SEEK_SET)||
        fread(data,1,count,track.file)!=count)return;
    if(SDL_PutAudioStreamData(track.stream,data,(int)count)){
        track.cursor=(track.cursor+count)%track.bytes;
        if(!sArcadeMusicReady.exchange(true,std::memory_order_acq_rel)&&getenv("BT3_SND_VERBOSE"))
            fprintf(stderr,"arcade: music %s (%u PCM bytes, streamed)\n",name,track.bytes);
    }
}

static SDL_GPUTexture *arcade_texture(const char *name,bool bc1=false) {
    char path[1400];
    arcade_asset_path(path,name,bc1?"bc1":"rgba");
    FILE *file = fopen(path, "rb");
    if (!file) return nullptr;
    uint32_t wh[2];
    if (fread(wh, 4, 2, file) != 2 || !wh[0] || !wh[1] || wh[0] > 4096 || wh[1] > 4096) {
        fclose(file);
        return nullptr;
    }
    if(bc1 && ((wh[0]&3)||(wh[1]&3))){fclose(file);return nullptr;}
    const size_t area=(size_t)wh[0]*wh[1];
    const size_t bytes=bc1?area/2:area*4;
    auto *rgba = static_cast<uint8_t *>(SDL_malloc(bytes));
    const bool valid = rgba && fread(rgba, 1, bytes, file) == bytes && fgetc(file) == EOF;
    fclose(file);
    if(valid)return make_strip(rgba,bytes,wh[0],wh[1],1,bc1);
    SDL_free(rgba);
    return nullptr;
}

static void arcade_chip(ImDrawList *dl,const char *label,float x,float baseline,float k,bool right=false,float fs=14.f) {
    const ImVec2 text=ImGui::GetFont()->CalcTextSizeA(fs*k,FLT_MAX,0.f,label);
    const float width=text.x+18*k;
    const float left=right?x-width:x;
    dl->AddRectFilled(ImVec2(left,baseline-16*k),ImVec2(left+width,baseline+4*k),IM_COL32(25,20,31,219),2*k);
    dl->AddText(ImGui::GetFont(),fs*k,ImVec2(left+9*k,baseline-14*k),IM_COL32(255,240,220,255),label);
}

static const char *arcade_context_label(unsigned view,bool es) {
    const unsigned context=view&3;
    return context==3?arcade_load_label(es):
        context==2?(es?"START para volver al título":"START to return to title"):
        (es?"Libre · START para volver":"Free play · START to return");
}

static void arcade_panorama(ImDrawList *dl, SDL_GPUTexture *texture, ImVec2 size, float sourceRatio) {
    const float ratio = size.x/size.y;
    const float u = ImMin(1.f,ratio/sourceRatio);
    const float v = ImMin(1.f,sourceRatio/ratio);
    dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)texture),ImVec2(0,0),size,
        ImVec2((1-u)*.5f,(1-v)*.57f),ImVec2((1+u)*.5f,(1-v)*.57f+v));
}

static bool arcade_draw_pixel_aura(ImDrawList *dl,ImVec2 base,float width,float height,
                                   unsigned form,double now,bool motion,int alpha){
    static auto *atlas=arcade_texture("aura-pixel-v2");
    if(!atlas)return false;
    static constexpr int poses[]={0,1,2,3,4,5,6,7};
    const int frame=motion?poses[(int)fmod(now*17.,8.)]:2;
    const float left=base.x-width*.5f;
    dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)atlas),
        ImVec2(left,base.y-height),ImVec2(left+width,base.y),
        ImVec2((form*128+.5f)/640.f,(frame*128+.5f)/1024.f),
        ImVec2(((form+1)*128-.5f)/640.f,((frame+1)*128-.5f)/1024.f),
        IM_COL32(255,255,255,alpha));
    return true;
}

static void arcade_ki_flame(ImDrawList *dl, ImVec2 base, float scale, unsigned power,
                            unsigned form, double now, bool motion) {
    const float energy=power/100.f;
    if(arcade_draw_pixel_aura(dl,base,(124+90*energy)*scale,
        (129+112*energy)*scale,form,now,motion,(int)(170+78*energy)))return;
    const ImU32 colors[5][3] = {
        {IM_COL32(28,68,111,135),IM_COL32(79,174,232,161),IM_COL32(189,239,255,186)},
        {IM_COL32(128,68,20,135),IM_COL32(235,149,30,161),IM_COL32(255,240,138,186)},
        {IM_COL32(136,80,32,135),IM_COL32(255,186,53,161),IM_COL32(255,243,175,186)},
        {IM_COL32(147,69,20,135),IM_COL32(255,174,52,161),IM_COL32(255,242,171,186)},
        {IM_COL32(115,42,67,135),IM_COL32(238,80,129,161),IM_COL32(255,211,228,186)}
    };
    const float clock=motion?(float)now:0.f,strength=power/100.f;
    for(int layer=0;layer<3;++layer){
        const float w=(42+55*strength)*(1-.23f*layer)*scale;
        const float height=(94+118*strength)*(1-.24f*layer)*scale;
        for(int tongue=-2;tongue<=2;++tongue){
            const float phase=clock*(11+layer*2)+tongue*1.73f+layer;
            const float root=base.x+tongue*w*.32f;
            const float lean=(tongue*.12f+.16f*sinf(phase))*w;
            const float rise=height*(1-.15f*abs(tongue))*(.86f+.14f*sinf(phase+1));
            const ImVec2 left(root-w*.33f,base.y), right(root+w*.32f,base.y);
            const ImVec2 tip(root+lean,base.y-rise);
            dl->PathLineTo(left);
            dl->PathBezierCubicCurveTo(ImVec2(left.x-w*.17f,base.y-rise*.35f),
                ImVec2(tip.x-w*.26f,tip.y+rise*.27f),tip,10);
            dl->PathBezierCubicCurveTo(ImVec2(tip.x+w*.04f,tip.y+rise*.31f),
                ImVec2(right.x+w*.20f,base.y-rise*.30f),right,10);
            dl->PathFillConcave(colors[form][layer]);
        }
    }
}

static void arcade_lightning(ImDrawList *dl,const ImVec2 *points,int count,float k,int alpha,bool pink=false){
    dl->AddPolyline(points,count,pink?IM_COL32(230,82,184,alpha/3):IM_COL32(65,133,250,alpha/3),6*k,0);
    dl->AddPolyline(points,count,pink?IM_COL32(255,150,219,alpha*2/3):IM_COL32(137,207,255,alpha*2/3),3*k,0);
    dl->AddPolyline(points,count,IM_COL32(248,251,255,alpha),1.2f*k,0);
}

static bool arcade_ki_draw(unsigned view, bool es, bool loading, ImVec2 size) {
    static SDL_GPUTexture *earth = arcade_texture("tierra");
    static SDL_GPUTexture *goku = arcade_texture("goku");
    static SDL_GPUTexture *poses = arcade_texture("ki-poses-v4");
    if (!earth || !goku || !poses) return false;
    const unsigned power = (view >> 5) & 127;
    const unsigned form = (view >> 12) & 7;
    const unsigned tap = (view >> 15) & 255;
    const unsigned run = view >> 23;
    static unsigned lastTap, lastForm, lastRun;
    static double sparkAt = -1., strikeAt = -1., nextStrike = 0., nextVoice = 0.;
    static double pulses[8]={-1,-1,-1,-1,-1,-1,-1,-1};
    static unsigned pulseWrite;
    const double now = ImGui::GetTime();
    const bool motion = Port_Setting("mod_title_motion", 1) != 0;
    auto *dl = ImGui::GetBackgroundDrawList();
    const float k = ImMin(size.x / 576.f, size.y / 432.f);
    const float mid = size.x * .5f;
    const float ground = size.y * (328.f/432.f);
    auto tex = [](SDL_GPUTexture *t) { return ImTextureRef((ImTextureID)(intptr_t)t); };
    arcade_panorama(dl,earth,size,768.f/222.f);
    dl->AddRectFilledMultiColor(ImVec2(0,0), size, IM_COL32(9,11,40,power*2), IM_COL32(9,11,40,power*2),
        IM_COL32(37,25,44,power/2), IM_COL32(37,25,44,power/2));
    if (run != lastRun) {
        lastRun = run;
        lastTap = lastForm = 0;
        arcade_audio_stop();
        sparkAt = strikeAt = -1.;
        for(double &pulse:pulses)pulse=-1.;
        pulseWrite=0;
        nextStrike = nextVoice = 0.;
    }
    sArcadeAudioLive = true;
    const float se = ImClamp(gPortSePercent, 0, 100) / 100.f;
    if (tap != lastTap) {
        lastTap = tap;
        sparkAt = now;
        pulses[pulseWrite++%IM_ARRAYSIZE(pulses)]=now;
        arcade_cue(sArcadeCharge, "charge", se);
    }
    if (form > lastForm) {
        arcade_cue(sArcadeFormCue, "form", se);
        if (lastForm < 3 && form >= 3 && now >= nextVoice) {
            arcade_cue(sArcadeVoice, "transform", .91f * ImClamp(gPortVoicePercent, 0, 100) / 100.f);
            nextVoice = now + 3.6;
        }
    }
    if (power >= 72 && now >= nextStrike && motion) {
        nextStrike = now + 1.8;
        strikeAt = now;
        arcade_cue(sArcadeThunder, "thunder", se);
    }
    lastForm = form;
    arcade_music(sArcadeTracks[0], "ki");
    if (power) {
        const float strength = power / 100.f;
        for (int i = 0; i < 8; ++i) {
            const float growth = ImMax(0.f, strength-i*.055f);
            const float side = i % 2 ? -1.f : 1.f;
            float x = mid + side*(9+i*3)*k, y = ground+(i%3)*4*k;
            for (int j = 0; j < 9; ++j) {
                const float fraction = ImClamp(growth*10-j,0.f,1.f);
                const float dx = side*(15+(i+j)%4*6)*fraction*k;
                const float dy = ((i%4<2?-2.f:1.f)+sinf(float(i*3+j*2))*5)*fraction*k;
                dl->AddLine(ImVec2(x,y+1.2f*k),ImVec2(x+dx,y+dy+1.2f*k),IM_COL32(212,158,106,190),(1.3f+2*growth)*k);
                dl->AddLine(ImVec2(x,y),ImVec2(x+dx,y+dy),IM_COL32(64,36,32,244),(1+2*growth)*k);
                if (fraction>.7f && j%3==1)
                    dl->AddLine(ImVec2(x+dx*.6f,y+dy*.6f),ImVec2(x+dx*.9f,y+dy*.6f+(i%2?5.f:-5.f)*k),
                        IM_COL32(72,42,37,212),1.3f*k);
                x += dx;
                y += dy;
            }
            const float lift = strength-.25f-i*.048f;
            if (lift <= 0) continue;
            x = mid+side*(63+i*22)*k;
            y = ground-lift*(96+(motion?15*sinf((float)now/0.34f+i):0))*k;
            const float rock = (4+i%4)*k;
            const ImVec2 points[] = {ImVec2(x-rock,y),ImVec2(x-rock/2,y-rock),
                ImVec2(x+rock,y-rock/2),ImVec2(x+rock*.7f,y+rock/2),ImVec2(x-rock/3,y+rock*.7f)};
            dl->AddConvexPolyFilled(points, IM_ARRAYSIZE(points), IM_COL32(98,68,55,255));
        }
    }
    if (motion && strikeAt >= 0. && now-strikeAt < .18) {
        const float x = mid+size.x*.28f;
        const ImVec2 bolt[] = {ImVec2(x,0),ImVec2(x-22*k,66*k),ImVec2(x-8*k,62*k),
            ImVec2(x-38*k,132*k),ImVec2(x-20*k,122*k),ImVec2(x-56*k,190*k)};
        const int alpha=(int)(255*(1-(now-strikeAt)/.18));
        arcade_lightning(dl,bolt,IM_ARRAYSIZE(bolt),k,alpha);
        const ImVec2 branch[]={bolt[2],ImVec2(bolt[2].x+17*k,bolt[2].y+16*k),ImVec2(bolt[2].x+25*k,bolt[2].y+41*k)};
        arcade_lightning(dl,branch,IM_ARRAYSIZE(branch),.57f*k,alpha*3/4);
    }
    if (power) arcade_ki_flame(dl,ImVec2(mid,ground+15*k),1.2f*k,power,form,now,motion);
    const int pose = power >= 65 ? 2 : power >= 21 ? 1 : 0;
    // Sample within the selected cell so filtering cannot pick up neighboring poses.
    const ImVec2 uv0 = power ? ImVec2((form*152+.5f)/760.f,(pose*172+.5f)/516.f) :
                               ImVec2(.5f/640.f,(7*128+.5f)/3072.f);
    const ImVec2 uv1 = power ? ImVec2(((form+1)*152-.5f)/760.f,((pose+1)*172-.5f)/516.f) :
                               ImVec2(127.5f/640.f,(8*128-.5f)/3072.f);
    const float halfWidth=(power?91.f:112.f)*1.2f*k;
    const float y0=ground-(244-(power?58:48))*1.2f*k;
    const float y1=y0+(power?198.f:224.f)*1.2f*k;
    const float shake=power>=97&&motion?roundf(sinf((float)now*140.f)*3.f)*1.2f*k:0.f;
    dl->AddImage(tex(power ? poses : goku), ImVec2(mid-halfWidth+shake,y0),ImVec2(mid+halfWidth+shake,y1),uv0,uv1);
    if (power && motion) {
        const float strength=power/100.f, milliseconds=(float)now*1000.f;
        const ImU32 tint=form==4?IM_COL32(255,111,155,255):form?IM_COL32(255,216,120,255):IM_COL32(145,231,255,255);
        for(int i=0;i<8+(int)(strength*30);++i){
            const float phase=fmodf(milliseconds*(.002f+strength*.002f)+i*.147f,1.f);
            const float x=mid+(i%2?-1.f:1.f)*(36+i*31%72)*(.63f+phase*.37f)*1.2f*k;
            const float y=ground+3.6f*k-phase*(120+strength*88)*1.2f*k;
            const auto alpha=(unsigned)(255*(1-phase)*(.35f+strength*.65f));
            dl->AddRectFilled(ImVec2(x,y),ImVec2(x+(2+i%3)*1.2f*k,y+(4+strength*10)*1.2f*k),
                (tint&0xffffffu)|(alpha<<24));
        }
        if(form>=2 && fmodf(milliseconds,210.f)<95.f){
            static constexpr float positions[]={.20f,.28f,.36f,.45f,.53f,.61f,.70f,.78f,.83f};
            static constexpr float ridge[]={0,.009f,-.025f,.019f,-.015f,.023f,-.022f,.016f,0};
            ImVec2 points[IM_ARRAYSIZE(positions)];
            for(int i=0;i<IM_ARRAYSIZE(positions);++i){
                const float x=246+positions[i]*274;
                const float y=205-i*9+240*(ridge[i]+.007f*sinf(i*2.7f+milliseconds*.07f));
                points[i]=ImVec2(mid+(x-384)*1.2f*k,ground+(y-244)*1.2f*k);
            }
            arcade_lightning(dl,points,IM_ARRAYSIZE(points),k,246,form==4);
        }
    }
    if(motion)for(double pulse:pulses){
        const float age=(float)((now-pulse)/.24);
        if(pulse<0 || age<0 || age>=1.f)continue;
        const int alpha=(int)(255*(1-age));
        const ImU32 color=form?IM_COL32(255,241,171,alpha):IM_COL32(180,238,255,alpha);
        dl->AddEllipse(ImVec2(mid,ground+1.2f*k),ImVec2((21+87*age)*1.2f*k,(3+13*age)*1.2f*k),
            color,0,0,(2.5f*(1-age)+.5f)*k);
        for(int i=0;i<6;++i){
            const float angle=(i+.5f)*3.1415927f/6.f,radius=35+age*45;
            const float x=cosf(angle)*1.2f*k,y=-sinf(angle)*1.2f*k;
            const float base=ground-41*1.2f*k;
            dl->AddLine(ImVec2(mid+x*radius,base+y*radius),ImVec2(mid+x*(radius+9),base+y*(radius+9)),color,2*k);
        }
    }
    esencia_menu_card(dl,12*k,10*k,124*k,26*k,k,false);
    dl->AddText(ImGui::GetFont(),15*k,ImVec2(20*k,15*k),IM_COL32_WHITE,es?"Carga de Ki":"Ki Charge");
    const float y = size.y-63*k;
    static const char *const forms[] = {"Base","SSJ","SSJ2","SSJ3","SSJ4"};
    char label[96];
    const float glyphFlash=sparkAt>=0?ImClamp(1.f-(float)((now-sparkAt)/.18),0.f,1.f):0.f;
    snprintf(label,sizeof(label),"%s  ·  %u%%",power>=100?(es?"MÁXIMO":"MAXIMUM"):forms[form],power);
    esencia_menu_card(dl, 16*k, y-9*k, 202*k, 49*k, k, false);
    const ImVec2 glyph(38*k,y+12*k);
    const float radius=(13+3*glyphFlash)*k;
    dl->AddCircleFilled(glyph,radius,IM_COL32(35,27,36,246),24);
    if(glyphFlash>0)dl->AddCircle(glyph,(radius+5*k*(1-glyphFlash)),
        IM_COL32(148,222,255,(int)(255*glyphFlash)),32,2*k);
    dl->AddCircle(glyph,radius,glyphFlash>0?IM_COL32(255,207,102,255):IM_COL32(169,136,95,220),32,1.2f*k);
    mod_pad_glyph(dl,MP_CROSS,glyph,(1+.24f*glyphFlash)*k);
    dl->AddText(ImGui::GetFont(),17*k,ImVec2(58*k,y),IM_COL32(255,226,147,255),label);
    dl->AddRectFilled(ImVec2(58*k,y+24*k),ImVec2(205*k,y+29*k),IM_COL32(76,56,91,255),2*k);
    if (power) dl->AddRectFilled(ImVec2(58*k,y+24*k),ImVec2((58+1.47f*power)*k,y+29*k),IM_COL32(255,190,95,255),2*k);
    if ((view & 3) != 2) {
        const int saved = Port_Setting(loading ? "arcade_ki_load_peak" : "arcade_ki_free_peak", 0);
        snprintf(label, sizeof(label), es ? "Récord %u%%" : "Best %u%%", ImMax(power, (unsigned)ImClamp(saved, 0, 100)));
        const auto bestSize = ImGui::GetFont()->CalcTextSizeA(15*k, FLT_MAX, 0.f, label);
        dl->AddText(ImGui::GetFont(), 15*k, ImVec2(size.x-bestSize.x-16*k, y), IM_COL32(255,226,147,255), label);
    }
    arcade_chip(dl,arcade_context_label(view,es),size.x-12*k,18*k,k,true);
    if((view&3)==1) arcade_chip(dl,es?"Mantén el máximo de Ki durante 3 s":"Keep maximum Ki for 3 s",16*k,size.y-12*k,k,false,12.f);
    return true;
}
