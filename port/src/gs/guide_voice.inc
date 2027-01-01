struct Lip {float x,y,w;};
#include "tracks.inc"
enum GuideVoice {GV_GRAND,GV_PUAR,GV_CELL,GV_OTRO,GV_YAMCHA,GV_JACKIE,GV_KAI,GV_MILK,GV_BLUE,GV_BLONDE,GV_BARD,GV_KING,GV_TOTAL};
static int guideTick(int count){return int(SDL_GetTicksNS()*60/1000000000%count);}
struct HostPose {int frame;bool gesture;};
static HostPose hostPose(int id,bool speaking,bool motion,int count,int fps=60){
    struct Clock {int seen;bool voiced;Uint64 origin;};
    static Clock clocks[GV_TOTAL]={};
    auto &c=clocks[id];
    int draw=ImGui::GetFrameCount();
    const Uint64 now=SDL_GetTicksNS();
    if(draw>c.seen+1 || !motion)c={};
    Uint64 tick=(now-c.origin)*fps/1000000000;
    if(speaking && !c.voiced && (!c.origin || tick>=count)){c.origin=now;tick=0;}
    c.seen=draw;c.voiced=speaking;
    return {motion?int(tick%count):0,motion && c.origin && tick<count};
}
static void guideStats(int id,int frame,bool voice,bool gesture,bool open){
    if(!guideTrace())return;
    static const char *names[]={"grand","puar","cell","otro","yamcha","jackie","shin","milk","blue","blonde","bardock","king"};
    struct Stats {Uint64 origin;int last,prev,draws,changes,voice,gesture,open;};
    static Stats stats[GV_TOTAL]={};
    auto &s=stats[id];
    int draw=ImGui::GetFrameCount();
    if(draw==s.last)return;
    Uint64 now=SDL_GetTicksNS();
    if(!s.origin || draw>s.last+1)s={now,draw,frame};
    s.draws++;s.changes+=frame!=s.prev;s.prev=frame;s.last=draw;
    s.voice+=voice;s.gesture+=gesture;s.open+=open;
    double dt=(now-s.origin)*1e-9;
    if(dt>=2){
        fprintf(stderr,"menuFPS %s draw %.2f changes %.2f voice %d gesture %d open %d\n",names[id],s.draws/dt,s.changes/dt,s.voice,s.gesture,s.open);
        s={now,draw,frame};
    }
}
static void guideLips(int id,ImDrawList *d,ImVec2 a,ImVec2 b,int frame,bool voice,bool gesture,const Lip *track){
    const float syllables[]={0,.84f,.46f,.08f,.7f,1,.31f,.02f,.4f,.25f,.73f,.12f,0,0,.91f,.54f,.3f};
    double t=fmod(ImGui::GetTime()*13.,double(IM_ARRAYSIZE(syllables)));
    int i=int(t);
    float open=ImLerp(syllables[i],syllables[(i+1)%IM_ARRAYSIZE(syllables)],float(t-i));
    guideStats(id,frame,voice,gesture,voice && open>.16f);
    if(!voice || open<=.16f)return;
    Lip p=track[frame];
    float w=p.w*(b.x-a.x),h=w*.55f*open;
    auto at=[&](float x,float y){return ImVec2(ImLerp(a.x,b.x,p.x)+w*x,ImLerp(a.y,b.y,p.y)+h*y);};
    const ImVec2 rim[]={at(-.5f,0),at(0,-.28f),at(.5f,0),at(.27f,.59f),at(0,.73f),at(-.29f,.54f)};
    d->AddConvexPolyFilled(rim,6,IM_COL32(55,16,18,239));
    if(open>.54f)d->AddTriangleFilled(at(-.25f,.38f),at(.24f,.31f),at(0,.68f),IM_COL32(158,55,58,246));
}
