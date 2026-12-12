struct EsenciaWeatherClip {
    SDL_AudioStream *stream{};
    SDL_AudioSpec spec{};
    Uint8 *pcm{};
    Uint32 bytes{};
    bool tried{};
};
static EsenciaWeatherClip sEsenciaRain,sEsenciaThunder;
static int sEsenciaThunderCycle=-1;
static double sEsenciaWeatherStart=-1.;
static constexpr float kEsenciaStormCycle=9.4f, kEsenciaLightningAt=3.9f;

static bool esencia_weather_read(EsenciaWeatherClip &clip, const char *wav) {
    if (clip.stream) return true;
    if (clip.tried) return false;
    const SDL_AudioDeviceID dev=Port_AudioDevice();
    if (!dev) return false;
    clip.tried=true;
    char path[1400];
    const char *esencia = getenv("BT3_ESENCIA_TITLE");
    if (esencia && *esencia) snprintf(path,sizeof(path),"%s/%s",esencia,wav);
    else snprintf(path,sizeof(path),"%s/tagteam-ui/%s",Port_FileRoot(),wav);
    if (!SDL_LoadWAV(path,&clip.spec,&clip.pcm,&clip.bytes)) return false;
    clip.stream=SDL_CreateAudioStream(&clip.spec,nullptr);
    if (clip.stream && SDL_BindAudioStream(dev,clip.stream)) return true;
    if (clip.stream) SDL_DestroyAudioStream(clip.stream);
    clip.stream=nullptr;
    SDL_free(clip.pcm);
    clip.pcm=nullptr;
    return false;
}

static void esencia_weather_stop() {
    if (sEsenciaWeatherStart < 0.) return;
    if (sEsenciaRain.stream) SDL_ClearAudioStream(sEsenciaRain.stream);
    if (sEsenciaThunder.stream) SDL_ClearAudioStream(sEsenciaThunder.stream);
    sEsenciaWeatherStart=-1.;
    sEsenciaThunderCycle=-1;
    if (getenv("BT3_SND_VERBOSE")) fprintf(stderr,"esencia weather: stopped\n");
}

static void esencia_weather_play(float t) {
    const float controls=ImClamp(gPortSePercent,0,100)/100.f;
    if (esencia_weather_read(sEsenciaRain,"esencia-lluvia.wav")) {
        SDL_SetAudioStreamGain(sEsenciaRain.stream,controls*ImMin(t*2.f,1.f));
        const int queued=SDL_GetAudioStreamQueued(sEsenciaRain.stream);
        if (queued>=0 && (Uint32)queued<=sEsenciaRain.bytes/6) {
            SDL_PutAudioStreamData(sEsenciaRain.stream,sEsenciaRain.pcm,(int)sEsenciaRain.bytes);
        }
    }
    const int cycle=(int)(t/kEsenciaStormCycle);
    const float phase=fmodf(t,kEsenciaStormCycle);
    if (phase>=kEsenciaLightningAt+.28f && phase<kEsenciaLightningAt+.90f &&
        sEsenciaThunderCycle!=cycle && esencia_weather_read(sEsenciaThunder,"esencia-trueno.wav")) {
        sEsenciaThunderCycle=cycle;
        SDL_SetAudioStreamGain(sEsenciaThunder.stream,controls);
        SDL_PutAudioStreamData(sEsenciaThunder.stream,sEsenciaThunder.pcm,(int)sEsenciaThunder.bytes);
        SDL_FlushAudioStream(sEsenciaThunder.stream);
        if (getenv("BT3_SND_VERBOSE")) fprintf(stderr,"esencia weather: thunder %d\n",cycle);
    }
}
