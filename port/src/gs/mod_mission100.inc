#include "ultimate_team.inc"
#include "mission100_view.h"
static Mission100View mission100View{};
static std::mutex mission100Lock;
extern "C" void Port_Mission100Publish(const Mission100View *v){
    std::lock_guard<std::mutex> lock(mission100Lock);
    mission100View=v?*v:Mission100View{};
}
static Mission100View mission100_snapshot(){
    std::lock_guard<std::mutex> lock(mission100Lock);
    return mission100View;
}
#include "ultimate_speech.inc"
#include "ultimate_lab_lights.inc"
// Position and slope are projected from each native model's lip UVs at the exact
// frame drawn. Dialogue drives a syllable envelope, independent of animation FPS.
static void lab_mouth(ImDrawList *d,int actor,int frame,int speech,ImVec2 lo,ImVec2 hi){
    if(!labSmooth[actor])return;
    static const float lips[2][160][4]={
        {
            {80.717f,108.577f,87.135f,109.014f},
            {80.743f,108.569f,87.161f,109.008f},
            {80.819f,108.543f,87.238f,108.989f},
            {80.943f,108.502f,87.362f,108.959f},
            {81.112f,108.445f,87.532f,108.919f},
            {81.324f,108.375f,87.744f,108.868f},
            {81.576f,108.293f,87.997f,108.809f},
            {81.798f,108.234f,88.220f,108.760f},
            {82.035f,108.174f,88.460f,108.709f},
            {82.296f,108.109f,88.723f,108.653f},
            {82.580f,108.040f,89.008f,108.593f},
            {82.883f,107.965f,89.314f,108.529f},
            {83.205f,107.887f,89.637f,108.462f},
            {83.492f,107.813f,89.925f,108.406f},
            {83.746f,107.743f,90.180f,108.360f},
            {84.010f,107.670f,90.442f,108.313f},
            {84.281f,107.596f,90.713f,108.265f},
            {84.558f,107.520f,90.989f,108.216f},
            {84.735f,107.442f,91.165f,108.145f},
            {84.877f,107.362f,91.306f,108.065f},
            {85.019f,107.282f,91.448f,107.985f},
            {85.161f,107.202f,91.590f,107.905f},
            {85.275f,107.122f,91.703f,107.823f},
            {85.306f,107.040f,91.732f,107.735f},
            {85.337f,106.961f,91.761f,107.648f},
            {85.367f,106.884f,91.789f,107.564f},
            {85.396f,106.809f,91.816f,107.483f},
            {85.435f,106.740f,91.852f,107.401f},
            {85.479f,106.677f,91.893f,107.320f},
            {85.521f,106.619f,91.932f,107.245f},
            {85.560f,106.565f,91.967f,107.176f},
            {85.595f,106.515f,91.999f,107.112f},
            {85.628f,106.471f,92.028f,107.054f},
            {85.706f,106.509f,92.108f,107.076f},
            {85.785f,106.556f,92.188f,107.108f},
            {85.854f,106.598f,92.258f,107.136f},
            {85.912f,106.634f,92.317f,107.161f},
            {85.958f,106.662f,92.364f,107.180f},
            {85.993f,106.683f,92.399f,107.195f},
            {86.014f,106.697f,92.420f,107.204f},
            {86.021f,106.701f,92.428f,107.207f},
            {86.020f,106.699f,92.427f,107.205f},
            {86.018f,106.695f,92.425f,107.200f},
            {86.015f,106.686f,92.422f,107.192f},
            {86.009f,106.675f,92.416f,107.180f},
            {86.001f,106.660f,92.408f,107.165f},
            {85.990f,106.642f,92.397f,107.147f},
            {85.977f,106.621f,92.383f,107.125f},
            {85.960f,106.596f,92.366f,107.100f},
            {85.940f,106.569f,92.346f,107.072f},
            {85.916f,106.538f,92.322f,107.041f},
            {85.889f,106.504f,92.294f,107.006f},
            {85.857f,106.467f,92.262f,106.968f},
            {85.822f,106.427f,92.226f,106.927f},
            {85.783f,106.385f,92.187f,106.884f},
            {85.740f,106.339f,92.143f,106.838f},
            {85.694f,106.291f,92.096f,106.789f},
            {85.644f,106.241f,92.045f,106.737f},
            {85.590f,106.189f,91.991f,106.683f},
            {85.534f,106.134f,91.933f,106.627f},
            {85.474f,106.077f,91.873f,106.569f},
            {85.412f,106.019f,91.810f,106.509f},
            {85.348f,105.959f,91.744f,106.448f},
            {85.283f,105.898f,91.677f,106.385f},
            {85.215f,105.835f,91.609f,106.321f},
            {85.148f,105.772f,91.540f,106.255f},
            {85.079f,105.707f,91.470f,106.189f},
            {85.011f,105.642f,91.401f,106.123f},
            {84.944f,105.577f,91.332f,106.056f},
            {84.878f,105.511f,91.265f,105.989f},
            {84.813f,105.446f,91.199f,105.921f},
            {84.751f,105.381f,91.136f,105.855f},
            {84.692f,105.316f,91.076f,105.788f},
            {84.636f,105.252f,91.019f,105.723f},
            {84.585f,105.189f,90.966f,105.658f},
            {84.537f,105.127f,90.918f,105.594f},
            {84.494f,105.066f,90.875f,105.532f},
            {84.457f,105.007f,90.837f,105.471f},
            {84.425f,104.949f,90.805f,105.413f},
            {84.399f,104.894f,90.779f,105.356f},
            {84.380f,104.840f,90.759f,105.301f},
            {84.367f,104.788f,90.746f,105.248f},
            {84.361f,104.739f,90.740f,105.198f},
            {84.361f,104.692f,90.742f,105.151f},
            {84.369f,104.648f,90.750f,105.106f},
            {84.384f,104.606f,90.766f,105.064f},
            {84.405f,104.567f,90.788f,105.025f},
            {84.434f,104.532f,90.818f,104.989f},
            {84.469f,104.499f,90.855f,104.957f},
            {84.511f,104.469f,90.899f,104.927f},
            {84.560f,104.443f,90.949f,104.901f},
            {84.614f,104.420f,91.005f,104.879f},
            {84.674f,104.400f,91.067f,104.859f},
            {84.740f,104.383f,91.135f,104.844f},
            {84.810f,104.370f,91.207f,104.831f},
            {84.885f,104.360f,91.284f,104.822f},
            {84.964f,104.354f,91.365f,104.817f},
            {85.046f,104.351f,91.450f,104.815f},
            {85.131f,104.351f,91.537f,104.817f},
            {85.219f,104.355f,91.627f,104.822f},
            {85.307f,104.362f,91.718f,104.830f},
            {85.397f,104.372f,91.810f,104.842f},
            {85.487f,104.386f,91.902f,104.857f},
            {85.577f,104.402f,91.994f,104.875f},
            {85.667f,104.422f,92.085f,104.896f},
            {85.754f,104.444f,92.175f,104.920f},
            {85.840f,104.469f,92.263f,104.946f},
            {85.923f,104.497f,92.348f,104.976f},
            {86.004f,104.528f,92.429f,105.008f},
            {86.080f,104.561f,92.507f,105.042f},
            {86.153f,104.597f,92.581f,105.079f},
            {86.221f,104.635f,92.651f,105.118f},
            {86.285f,104.675f,92.716f,105.160f},
            {86.343f,104.717f,92.775f,105.203f},
            {86.396f,104.761f,92.829f,105.248f},
            {86.444f,104.806f,92.878f,105.295f},
            {86.486f,104.854f,92.920f,105.343f},
            {86.522f,104.902f,92.957f,105.393f},
            {86.553f,104.953f,92.987f,105.444f},
            {86.578f,105.004f,93.012f,105.497f},
            {86.597f,105.057f,93.031f,105.550f},
            {86.610f,105.110f,93.045f,105.604f},
            {86.618f,105.165f,93.052f,105.659f},
            {86.621f,105.220f,93.054f,105.715f},
            {86.618f,105.275f,93.052f,105.771f},
            {86.611f,105.332f,93.044f,105.828f},
            {86.600f,105.388f,93.032f,105.885f},
            {86.585f,105.445f,93.016f,105.942f},
            {86.566f,105.502f,92.996f,106.000f},
            {86.544f,105.559f,92.973f,106.057f},
            {86.519f,105.616f,92.947f,106.114f},
            {86.491f,105.673f,92.919f,106.171f},
            {86.462f,105.729f,92.889f,106.228f},
            {86.432f,105.785f,92.857f,106.284f},
            {86.400f,105.840f,92.824f,106.339f},
            {86.368f,105.894f,92.791f,106.394f},
            {86.336f,105.948f,92.757f,106.448f},
            {86.304f,106.001f,92.724f,106.501f},
            {86.272f,106.052f,92.691f,106.553f},
            {86.241f,106.103f,92.659f,106.604f},
            {86.212f,106.152f,92.629f,106.653f},
            {86.184f,106.200f,92.600f,106.701f},
            {86.159f,106.246f,92.573f,106.748f},
            {86.135f,106.291f,92.548f,106.793f},
            {86.113f,106.334f,92.525f,106.836f},
            {86.093f,106.375f,92.505f,106.878f},
            {86.076f,106.415f,92.487f,106.917f},
            {86.061f,106.452f,92.471f,106.955f},
            {86.049f,106.487f,92.458f,106.990f},
            {86.038f,106.519f,92.447f,107.023f},
            {86.030f,106.550f,92.439f,107.054f},
            {86.024f,106.577f,92.432f,107.082f},
            {86.020f,106.603f,92.428f,107.107f},
            {86.017f,106.625f,92.425f,107.130f},
            {86.016f,106.645f,92.424f,107.150f},
            {86.016f,106.662f,92.423f,107.167f},
            {86.017f,106.676f,92.424f,107.181f},
            {86.018f,106.687f,92.425f,107.192f},
            {86.019f,106.695f,92.426f,107.200f},
            {86.020f,106.699f,92.427f,107.205f},
        },
        {
            {109.229f,100.039f,115.319f,100.671f},
            {109.195f,100.031f,115.291f,100.662f},
            {109.094f,100.007f,115.209f,100.638f},
            {108.930f,99.968f,115.076f,100.598f},
            {108.706f,99.916f,114.892f,100.544f},
            {108.424f,99.851f,114.660f,100.477f},
            {108.087f,99.775f,114.381f,100.397f},
            {107.586f,99.645f,113.942f,100.264f},
            {107.010f,99.497f,113.432f,100.111f},
            {106.373f,99.336f,112.863f,99.944f},
            {105.678f,99.164f,112.240f,99.764f},
            {104.806f,98.940f,111.435f,99.531f},
            {103.865f,98.702f,110.561f,99.283f},
            {102.872f,98.456f,109.631f,99.024f},
            {101.786f,98.174f,108.602f,98.728f},
            {100.645f,97.879f,107.513f,98.417f},
            {99.465f,97.582f,106.381f,98.101f},
            {98.232f,97.264f,105.188f,97.764f},
            {96.974f,96.948f,103.964f,97.425f},
            {95.706f,96.634f,102.724f,97.088f},
            {94.438f,96.326f,101.477f,96.754f},
            {93.166f,96.024f,100.222f,96.425f},
            {91.956f,95.729f,99.024f,96.103f},
            {90.765f,95.442f,97.841f,95.788f},
            {89.613f,95.172f,96.694f,95.490f},
            {88.554f,94.933f,95.637f,95.226f},
            {87.521f,94.705f,94.604f,94.972f},
            {86.579f,94.503f,93.662f,94.745f},
            {85.734f,94.326f,92.814f,94.546f},
            {84.927f,94.160f,92.005f,94.358f},
            {84.225f,94.019f,91.300f,94.199f},
            {83.649f,93.908f,90.722f,94.073f},
            {83.117f,93.806f,90.187f,93.957f},
            {82.633f,93.713f,89.700f,93.852f},
            {82.256f,93.644f,89.322f,93.773f},
            {81.967f,93.591f,89.031f,93.714f},
            {81.724f,93.548f,88.787f,93.664f},
            {81.546f,93.516f,88.608f,93.628f},
            {81.421f,93.494f,88.483f,93.604f},
            {81.345f,93.481f,88.405f,93.589f},
            {81.318f,93.476f,88.379f,93.583f},
            {81.319f,93.474f,88.380f,93.581f},
            {81.321f,93.469f,88.382f,93.576f},
            {81.324f,93.459f,88.385f,93.567f},
            {81.328f,93.446f,88.388f,93.554f},
            {81.332f,93.430f,88.392f,93.538f},
            {81.336f,93.410f,88.397f,93.519f},
            {81.340f,93.386f,88.401f,93.496f},
            {81.344f,93.359f,88.405f,93.470f},
            {81.348f,93.329f,88.408f,93.441f},
            {81.351f,93.296f,88.410f,93.408f},
            {81.353f,93.261f,88.412f,93.373f},
            {81.354f,93.222f,88.413f,93.335f},
            {81.354f,93.180f,88.413f,93.295f},
            {81.353f,93.136f,88.411f,93.252f},
            {81.351f,93.089f,88.408f,93.206f},
            {81.347f,93.040f,88.404f,93.158f},
            {81.343f,92.989f,88.399f,93.108f},
            {81.338f,92.936f,88.393f,93.056f},
            {81.331f,92.881f,88.386f,93.002f},
            {81.324f,92.824f,88.378f,92.946f},
            {81.316f,92.765f,88.369f,92.889f},
            {81.307f,92.705f,88.360f,92.830f},
            {81.299f,92.644f,88.350f,92.769f},
            {81.290f,92.581f,88.340f,92.708f},
            {81.281f,92.517f,88.330f,92.645f},
            {81.272f,92.452f,88.320f,92.581f},
            {81.264f,92.386f,88.312f,92.517f},
            {81.257f,92.320f,88.304f,92.452f},
            {81.252f,92.253f,88.297f,92.386f},
            {81.247f,92.185f,88.292f,92.320f},
            {81.245f,92.118f,88.288f,92.254f},
            {81.245f,92.050f,88.287f,92.187f},
            {81.246f,91.982f,88.288f,92.121f},
            {81.251f,91.914f,88.292f,92.055f},
            {81.258f,91.847f,88.298f,91.989f},
            {81.268f,91.780f,88.308f,91.924f},
            {81.281f,91.714f,88.320f,91.859f},
            {81.298f,91.649f,88.337f,91.795f},
            {81.318f,91.584f,88.357f,91.732f},
            {81.342f,91.521f,88.380f,91.671f},
            {81.370f,91.458f,88.408f,91.610f},
            {81.401f,91.398f,88.439f,91.551f},
            {81.436f,91.338f,88.474f,91.493f},
            {81.475f,91.280f,88.513f,91.437f},
            {81.517f,91.224f,88.556f,91.383f},
            {81.563f,91.171f,88.603f,91.332f},
            {81.613f,91.119f,88.653f,91.282f},
            {81.665f,91.069f,88.706f,91.234f},
            {81.721f,91.022f,88.763f,91.189f},
            {81.779f,90.978f,88.823f,91.147f},
            {81.840f,90.936f,88.885f,91.107f},
            {81.904f,90.897f,88.949f,91.070f},
            {81.969f,90.861f,89.015f,91.036f},
            {82.035f,90.828f,89.083f,91.005f},
            {82.103f,90.798f,89.152f,90.977f},
            {82.172f,90.772f,89.222f,90.953f},
            {82.240f,90.749f,89.292f,90.932f},
            {82.309f,90.730f,89.362f,90.914f},
            {82.377f,90.714f,89.432f,90.900f},
            {82.444f,90.702f,89.500f,90.890f},
            {82.509f,90.694f,89.567f,90.884f},
            {82.573f,90.689f,89.632f,90.881f},
            {82.634f,90.689f,89.694f,90.882f},
            {82.692f,90.693f,89.754f,90.886f},
            {82.747f,90.700f,89.810f,90.895f},
            {82.798f,90.712f,89.862f,90.907f},
            {82.846f,90.727f,89.911f,90.924f},
            {82.889f,90.747f,89.954f,90.944f},
            {82.927f,90.770f,89.994f,90.968f},
            {82.960f,90.798f,90.028f,90.995f},
            {82.988f,90.829f,90.057f,91.026f},
            {83.011f,90.864f,90.080f,91.061f},
            {83.028f,90.903f,90.098f,91.099f},
            {83.040f,90.945f,90.110f,91.141f},
            {83.045f,90.991f,90.116f,91.186f},
            {83.045f,91.040f,90.116f,91.234f},
            {83.039f,91.093f,90.110f,91.286f},
            {83.027f,91.149f,90.099f,91.340f},
            {83.010f,91.207f,90.082f,91.397f},
            {82.987f,91.269f,90.059f,91.456f},
            {82.959f,91.333f,90.031f,91.518f},
            {82.926f,91.399f,89.998f,91.582f},
            {82.888f,91.467f,89.960f,91.648f},
            {82.845f,91.538f,89.917f,91.716f},
            {82.798f,91.610f,89.870f,91.786f},
            {82.748f,91.684f,89.819f,91.857f},
            {82.694f,91.759f,89.765f,91.929f},
            {82.637f,91.835f,89.707f,92.002f},
            {82.577f,91.912f,89.647f,92.076f},
            {82.515f,91.989f,89.585f,92.151f},
            {82.451f,92.067f,89.521f,92.226f},
            {82.386f,92.145f,89.456f,92.300f},
            {82.321f,92.222f,89.389f,92.375f},
            {82.255f,92.299f,89.323f,92.449f},
            {82.189f,92.376f,89.256f,92.522f},
            {82.123f,92.451f,89.190f,92.595f},
            {82.058f,92.525f,89.125f,92.666f},
            {81.995f,92.598f,89.061f,92.736f},
            {81.933f,92.669f,88.999f,92.805f},
            {81.873f,92.738f,88.938f,92.871f},
            {81.816f,92.805f,88.880f,92.936f},
            {81.761f,92.870f,88.825f,92.998f},
            {81.709f,92.932f,88.772f,93.058f},
            {81.660f,92.992f,88.723f,93.115f},
            {81.614f,93.048f,88.676f,93.170f},
            {81.571f,93.102f,88.634f,93.221f},
            {81.532f,93.152f,88.594f,93.270f},
            {81.496f,93.199f,88.558f,93.316f},
            {81.464f,93.243f,88.526f,93.358f},
            {81.436f,93.283f,88.497f,93.396f},
            {81.411f,93.320f,88.472f,93.432f},
            {81.389f,93.352f,88.450f,93.463f},
            {81.371f,93.381f,88.432f,93.492f},
            {81.355f,93.407f,88.416f,93.516f},
            {81.343f,93.428f,88.404f,93.536f},
            {81.333f,93.445f,88.394f,93.553f},
            {81.326f,93.459f,88.387f,93.567f},
            {81.322f,93.468f,88.383f,93.576f},
            {81.319f,93.474f,88.380f,93.581f},
        },

    };
    static const float syllables[]={0,.52f,1,.55f,0,.88f,.50f,0,0,.65f,.9f,.25f,0,.48f,1,.33f,0,0,0};
    static int line=-1,which=-1,previous=-3;
    static double began=0;
    const int now=ImGui::GetFrameCount();
    if(line!=speech || which!=actor || now-previous>1){
        line=speech;which=actor;began=ImGui::GetTime();
        if(guideTrace())fprintf(stderr,"guide: line %d actor=%d\n",line,actor+17);
    }
    previous=now;
    const double t=fmod((ImGui::GetTime()-began)*14.,double(IM_ARRAYSIZE(syllables)));
    const int j=int(t);
    const float open=ImLerp(syllables[j],syllables[(j+1)%IM_ARRAYSIZE(syllables)],float(t-j));
    if(open<.16f)return;
    const float *p=lips[actor][frame];
    const float width=actor?189.f:177.f;
    auto pixel=[&](float x,float y){
        return ImVec2(ImLerp(lo.x,hi.x,(x/width-.002f)/.996f),ImLerp(lo.y,hi.y,(y/496.f-.002f)/.996f));
    };
    const float depth=(p[2]-p[0])*.62f*open;
    auto lip=[&](float u,float v){
        return pixel(ImLerp(p[0],p[2],u),ImLerp(p[1],p[3],u)+depth*v);
    };
    const ImVec2 mouth[]={lip(0,0),lip(.5f,-.13f),lip(1,0),lip(.82f,.56f),lip(.56f,.92f),lip(.32f,.85f),lip(.14f,.53f)};
    d->AddConvexPolyFilled(mouth,IM_ARRAYSIZE(mouth),IM_COL32(52,16,14,255));
    if(open>.55f){
        const ImVec2 inner[]={lip(.28f,.56f),lip(.55f,.38f),lip(.78f,.5f),lip(.53f,.8f)};
        d->AddConvexPolyFilled(inner,4,IM_COL32(137,43,39,255));
    }
}


static void mission100_draw(const Mission100View &v,bool sceneOnly=false){
    auto*d=ImGui::GetForegroundDrawList();
    auto size=ImGui::GetIO().DisplaySize;
    float k=size.y/720.f,W=size.x/k,panel=ImMin(610.f,W*.54f);
    auto pt=[&](float x,float y){return ImVec2(k*x,k*y);};
    auto box=[&](float x,float y,float w,float h,ImU32 color){d->AddRectFilled(pt(x,y),pt(x+w,y+h),color,6*k);};
    ImFont *font=Ui_FontBold();if(!font)font=ImGui::GetFont();
    auto label=[&](const char*s,float x,float y,float fs,float limit,ImU32 color){
        float len=font->CalcTextSizeA(fs*k,FLT_MAX,0,s).x;
        if(len>limit*k)fs*=limit*k/len;
        d->AddText(font,fs*k,pt(x+1,y+1),IM_COL32(8,10,18,210),s);
        d->AddText(font,fs*k,pt(x,y),color,s);
    };
    const bool es=Port_Setting("mod_language",1)==1,motion=Port_Setting("mod_title_motion",1)!=0;
    const double t=motion?ImGui::GetTime():0.;
    static auto*lab=esencia_title_tex("m100-lab");
    // Preserve the roof-to-floor proportions; reserve the lower left for the list.
    const float scale=W/1983.f,dy=287.f-445.f*scale;
    const float roof=ImMax(35.f,dy+120*scale),floorEdge=dy+550*scale;
    // The laboratory and both actors share a camera. Panel and glyph coordinates stay in screen space.
    static int target=-1;
    static float zoom=1,shift=0,startZoom=1,startShift=0,weight=0,startWeight=0,elapsed=0;
    const int focus=v.screen==1?0:v.screen==2?2:1;
    if(target!=focus){startZoom=zoom;startShift=shift;startWeight=weight;elapsed=0;target=focus;}
    elapsed=motion?ImMin(1.f,elapsed+ImMin(ImGui::GetIO().DeltaTime,.05f)/.78f):1.f;
    const float blend=elapsed*elapsed*(3-2*elapsed);
    const float endZoom=focus?1.39f:1.f;
    const float endShift=focus==1?-.267f:focus==2?-.386f:0.f;
    weight=startWeight+((focus==1?1.f:focus==2?-1.f:0.f)-startWeight)*blend;
    zoom=startZoom+(endZoom-startZoom)*blend;
    shift=startShift+(endShift-startShift)*blend;
    auto camera=[&](float x,float y){return pt(x*zoom+W*shift,390+(y-390)*zoom);};
    auto world=[&](float x,float y){
        float sy=y<120 ? roof*y/120 : y>550 ? floorEdge+(720-floorEdge)*(y-550)/243 : roof+(floorEdge-roof)*(y-120)/430;
        return camera(x*scale,sy);
    };
    box(0,0,W,720,IM_COL32(25,31,42,255));
    if(lab){
        ImTextureRef tex((ImTextureID)(intptr_t)lab);
        const int rows[]={0,120,550,793};
        for(int i=0;i<3;i++)
            d->AddImage(tex,world(0,rows[i]),world(1983,rows[i+1]),ImVec2(0,rows[i]/793.f),ImVec2(1,rows[i+1]/793.f));
    }
    if(v.screen==2 && motion){
        const float lamps[][2]={{815,154},{1179,177},{1603,255},{1388,138},{1654,45}};
        for(int i=0;i<5;i++){
            float flicker=.55f+.25f*sinf(t*4.7+i)+.2f*sinf(t*11.3+i*1.9);
            auto c=world(lamps[i][0],lamps[i][1]);
            d->AddEllipseFilled(c,pt(27*scale*zoom,9*scale*zoom),IM_COL32(255,191,72,(int)(78*flicker)));
        }
        const float leds[][2]={{1361,329},{1474,347},{1628,372},{1739,364}};
        for(int i=0;i<4;i++){
            auto pos=world(leds[i][0],leds[i][1]);float x=pos.x/k,y=pos.y/k;
            box(x-3,y-2,7,4,IM_COL32(255,212,106,(int)(100+95*sinf(t*(2+i*.3)+i))));
        }
    }
    if (v.screen != 2) ultimate_lab_lights(d,world,scale*zoom*k,t,motion);
    SDL_GPUTexture *actors[]={lab_actor(0),lab_actor(1)};
    float room=W-panel-58,h=ImMin(525.f,room*.92f);
    ImVec2 heads[2];
    for(int i=1;i>=0;i--){
        float height=ImMin(420.f,h)*(i?.94f:1.f),w=height*(i?189.f:177.f)/496;
        float x=ImMax(panel+36+room*(i?.73f:.31f),W*(i?.85f:.69f)),floor=i?593:622;
        heads[i]=camera(x,floor-height);
        int frame=lab_frame(i,motion);
        d->AddEllipseFilled(camera(x,floor),pt(w*.4f*zoom,8*zoom),IM_COL32(8,11,16,110));
        const float offFocus=ImMax(0.f,i?weight:-weight);
        const int light=255-(int)(32.f*offFocus);
        if(actors[i])lab_draw(d,actors[i],i,frame,camera(x-w/2,floor-height),camera(x+w/2,floor),IM_COL32(light,light,light,255));
        if(actors[i] && motion && v.speech>0 && v.speech<=IM_ARRAYSIZE(ultimateSpeech) && i==(v.speaker==1))
            lab_mouth(d,i,frame,v.speech,camera(x-w/2,floor-height),camera(x+w/2,floor));
    }
    const ImU32 ink=IM_COL32(19,22,38,237),white=IM_COL32(251,248,238,255),gold=IM_COL32(255,217,132,255);
    if(v.speech>0 && v.speech<=IM_ARRAYSIZE(ultimateSpeech)){
        const char *phrase=ultimateSpeech[v.speech-1][es?1:0];
        ImFont *body=ImGui::GetFont();
        const float fs=18*k,wrap=ImMin(330.f,W*.34f)*k;
        auto measure=body->CalcTextSizeA(fs,FLT_MAX,wrap,phrase);
        auto head=heads[v.speaker==1];
        const float bw=measure.x+28*k,bh=measure.y+18*k;
        float x=ImClamp(head.x-bw*.58f,18*k,size.x-bw-18*k);
        float y=ImMax(10*k,head.y-bh-12*k);
        ImVec2 a(x,y),b(x+bw,y+bh);
        auto shade=IM_COL32(20,25,38,222);
        d->AddRectFilled(a,b,shade,7*k);
        float tail=ImClamp(head.x,x+12*k,b.x-12*k);
        d->AddTriangleFilled(ImVec2(tail-6*k,b.y),ImVec2(tail+6*k,b.y),ImVec2(tail,b.y+7*k),shade);
        d->AddText(body,fs,ImVec2(x+14*k,y+9*k),white,phrase,nullptr,wrap);
    }
    if(sceneOnly)return;
    char s[320];
    if(v.screen){
        const char *titles[]={"","Ultimate Battle","Sim Dragon",es?"Supervivencia":"Survival",es?"Fusión de discos":"Disc Fusion"};
        const char *modes[]={"Sim Dragon",es?"Misión 100":"Mission 100",v.locked?"???":titles[3],titles[4]};
        const char *sim[]={es?"Comenzar":"Start",es?"Clasificación":"Ranking",es?"Cómo jugar":"How to play"};
        const SimLabStyle labStyle{d,font,k};
        if(v.screen==2)labStyle.frame(24,248,panel,384);else box(24,259,panel,373,ink);
        const bool ranking=v.screen==2 && v.detail==1,help=v.screen==2 && v.detail==2;
        label(ranking?sim[1]:help?sim[2]:titles[v.screen],44,274,34,panel-40,gold);
        if(ranking){
            label(es?"Luchador":"Fighter",144,315,16,panel*.45f,gold);
            labStyle.text(es?"Puntos":"Points",38+(panel-28)*.81f,315,15,(panel-28)*.19f-12,gold,true);
            if(!v.count)label(es?"Todavía no hay puntuaciones.":"No scores recorded yet.",47,393,23,panel-54,white);
        }
        for(int i=0;i<v.count;i++){
            if(ranking){
                labStyle.record(38,342+i*54,panel-28,50,v.page+i+1,v.opponents[i],v.rank[i],v.cleared[i]?(es?"Recorrido completado":"Ladder cleared"):"",-1);
                continue;
            }
            if(v.screen==3 && v.detail && i!=v.row) continue;
            float y=v.screen==3 && v.detail ? 346 : 330+49*i;
            if(v.screen==2)labStyle.option(38,y,panel-28,43,i==v.row);else box(38,y,panel-28,43,!ranking && i==v.row?IM_COL32(127,82,43,255):IM_COL32(43,47,65,245));
            const char *name=v.screen==4?(i?(es?"Circuitos":"Course Battle"):(es?"Batalla de clasificación":"Ranking Battle")):v.screen==1?modes[i]:v.screen==2 && !ranking?sim[i]:v.names[i];

            if(v.screen==2 && i==v.row)labStyle.text(name,57,y+6,24,panel-66,IM_COL32(37,35,30,255));else label(name,57,y+6,24,panel-66,i==2 && v.screen==1 && v.locked?IM_COL32(166,168,179,255):white);
        }
        if(help){
            snprintf(s,sizeof s,"%d / 11",v.page+1);
            label(s,44,325,18,panel-40,gold);
            static const char *const simHelpEs[]={"Entrena a tu luchador y enfréntate a rivales cada vez más fuertes. Las victorias y los eventos te dan puntos.",
"Dispones de diez días antes de cada pelea. Las acciones que eliges y los eventos hacen avanzar el tiempo.",
"Después de cada combate puedes empezar otros diez días de preparación para el siguiente rival.",
"Elige entre entrenar, explorar, descansar o usar una semilla del ermitaño. Vigila la salud de tu luchador.",
"Vence a los siete rivales para completar el modo. Después de cada victoria puedes seguir entrenando o terminar el recorrido.",
"Los puntos acumulados se pueden convertir en puntos Z. Las mejores puntuaciones quedan en la clasificación.",
"Una derrota termina el recorrido. Pierdes los puntos acumulados y te quedas sin la recompensa en puntos Z.",
"Decide hasta dónde llegar. Si el siguiente rival es demasiado fuerte, puedes retirarte con los puntos que ya has ganado.",
"Cada nuevo recorrido empieza con los valores iniciales de salud, ataque, defensa y puntuación.",
"Empiezas con la versión normal del luchador. Las transformaciones están disponibles durante el combate.",
"En Misión 100 se pueden desbloquear más escenarios. Quizá Bulma pueda inventar algo…"};
            d->AddText(font,19*k,pt(44,360),white,es && (unsigned)v.page<IM_ARRAYSIZE(simHelpEs)?simHelpEs[v.page]:v.help,nullptr,(panel-42)*k);
        }else if(v.screen==3){
            snprintf(s,sizeof s,es?"Derrotados  %d     Puntos  %d":"Defeated  %d     Score  %d",v.rank[0],v.score);
            label(s,45,535,20,panel-45,white);
            static const char *const grades[]={"—","C","B","A","Z"};
            snprintf(s,sizeof s,es?"Rango  %s     Tiempo  %02d:%02d:%02d":"Rank  %s     Time  %02d:%02d:%02d",
                     grades[ImClamp(v.rank[1],0,4)],v.time[0],v.time[1],v.time[2]);
            label(s,45,565,20,panel-45,gold);
        }else if(v.screen==4){
            const char *desc=v.row?(es?"Enfréntate a los rivales del circuito en orden.":"Face each opponent in the course in order."):(es?"Desafía a un rival para subir en la clasificación.":"Challenge a rival to climb the rankings.");
            d->AddText(ImGui::GetFont(),18*k,pt(44,540),white,desc,nullptr,(panel-44)*k);
        }
        box(0,648,W,72,ink);
        ModPadHint choices[3];int n=0;
        if(!v.detail || (ranking && (v.page || v.pages>1)))choices[n++]={MP_UD,ranking?(es?"Desplazar":"Scroll"):(es?"Seleccionar":"Select")};
        if(!ranking)choices[n++]={MP_CROSS,v.screen==3 && v.detail?(es?"Elegir luchador":"Choose fighter"):
            help?(es?"Siguiente":"Next"):(es?"Confirmar":"Confirm")};
        choices[n++]={MP_TRIANGLE,es?"Volver":"Back"};
        mod_pad_hints(d,pt(30,667),(W-60)*k,k*1.15f,choices,n,17);
        return;
    }
    box(24,313,panel,318,ink);
    label(es?"MISIÓN 100":"MISSION 100",43,325,28,panel-40,gold);
    if(!v.detail){
        snprintf(s,sizeof(s),es?"Página %d / %d":"Page %d / %d",v.page+1,v.pages);
        label(s,panel-120,331,16,panel-40,white);
        for(int i=0;i<5;i++){
            float y=375+i*49;
            box(37,y,panel-26,45,i==v.row?IM_COL32(129,84,44,255):IM_COL32(45,48,67,240));
            snprintf(s,sizeof(s),"%03d",v.page*5+i+1);
            label(s,49,y+9,20,44,gold);
            label(v.names[i],104,y+6,22,panel-110,white);
            if(v.cleared[i])label(es?"Superada":"Cleared",105,y+28,13,panel-110,gold);
        }
    }else{
        label(v.names[v.row],44,366,25,panel-40,white);
        label(v.team,44,405,19,panel-40,gold);
        label(v.rule,44,433,18,panel-40,white);
        label(es?"Equipo rival":"Opponents",44,463,17,panel-40,gold);
        for(int i=0;i<v.count;i++){
            float space=(panel-40)/ImMax(v.count,1),x=44+i*space;
            float side=ImMin(space-10,76.f);
            box(x,486,space-6,102,IM_COL32(47,53,74,252));
            const int cid=v.opponents[i],costume=v.costumes[i];
            static auto *atlas=esencia_title_tex("m100-rivales");
            const int total=sizeof ultimateTeam/sizeof ultimateTeam[0],rows=(total+15)/16;
            int index=0;
            while(index<total && (ultimateTeam[index][0]!=cid || ultimateTeam[index][1]!=costume))index++;
            auto *tex=index<total?atlas:nullptr;
            ImVec2 uv0(0,0),uv1(1,1);
            if(tex){
                uv0=ImVec2((index%16+.005f)/16,(index/16+.005f)/rows);
                uv1=ImVec2((index%16+.995f)/16,(index/16+.995f)/rows);
            }else{
                tex=ms_art(Port_Beta8CostumeIdentity(cid,costume));
                if(!tex)tex=mh_portrait(cid,costume);
            }
            const float left=x+(space-6-side)*.5f;
            if(tex)d->AddImage(ImTextureRef((ImTextureID)(intptr_t)tex),pt(left,488),pt(left+side,488+side),uv0,uv1);
            char name[160];snprintf(name,sizeof name,"%s",Port_CharaName(cid));
            char *suffix=strchr(name,'[');if(suffix)*suffix=0;
            label(name,x+5,565,18,space-15,white);
        }
        if(v.cleared[v.row]){
            snprintf(s,sizeof(s),es?"Mejor marca   %02d:%02d:%02d     %d puntos":"Personal best   %02d:%02d:%02d     %d points",v.time[0],v.time[1],v.time[2],v.score);
            label(s,44,594,17,panel-40,white);
        }
    }
    box(0,648,W,72,ink);
    ModPadHint hints[4];int n=0;
    if(!v.detail){hints[n++]={MP_UD,es?"Misión":"Mission"};if(v.pages>1)hints[n++]={MP_LR,es?"Página":"Page"};}
    hints[n++]={MP_CROSS,v.detail?(es?"Elegir equipo":"Choose team"):(es?"Ver misión":"Mission details")};
    hints[n++]={MP_TRIANGLE,es?"Volver":"Back"};
    mod_pad_hints(d,pt(30,667),(W-60)*k,k*1.15f,hints,n,17);
}

static void sim_lab_scene(int speech){
    Mission100View lab{};
    lab.screen=2;lab.speaker=1;lab.speech=speech;
    mission100_draw(lab,true);
}
