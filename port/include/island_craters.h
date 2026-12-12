/* Source coordinates in the authored collision mesh, one record per support triangle. */
static const float islandSupports[][10]={
#include "island_supports.inc"
};

static int island_support(unsigned slot,float x,float y,float z,float scale) {
    float nearest=1e20f;
    int best=2;
    static struct {float x,y,z,scale;int material;} cache[TD_MAX];
    if(cache[slot].material && cache[slot].x==x && cache[slot].y==y && cache[slot].z==z && cache[slot].scale==scale)
        return cache[slot].material;
    cache[slot].x=x;cache[slot].y=y;cache[slot].z=z;cache[slot].scale=scale;
    x/=scale; y/=scale; z/=scale;
    for(unsigned i=0;i<sizeof(islandSupports)/sizeof(islandSupports[0]);++i){
        const float *p=islandSupports[i];
        float bx=p[3]-p[0],bz=p[5]-p[2],cx=p[6]-p[0],cz=p[8]-p[2];
        float det=bx*cz-bz*cx,dx=x-p[0],dz=z-p[2];
        float u=(dx*cz-dz*cx)/det,v=(bx*dz-bz*dx)/det;
        if(u<-.001f||v<-.001f||u+v>1.001f)continue;
        float distance=fabsf(y-(p[1]+u*(p[4]-p[1])+v*(p[7]-p[1])));
        if(distance<nearest){nearest=distance;best=(int)p[9];}
    }
    cache[slot].material=best;
    return best;
}

typedef struct {
    TerrainGpuEmit *emit;
    const TdState *state;
    int material[TD_MAX];
} IslandWallPass;

static void island_wall(const float *v,void *user){
    IslandWallPass *pass=user;
    float nearest=1e30f;
    int material=2;
    for(int i=0;i<pass->state->count;i++){
        const TdScar *s=&pass->state->scars[i];
        float dx=v[0]-s->ax,dy=v[1]-s->ay,dz=v[2]-s->az;
        float d=dx*dx+dy*dy+dz*dz;
        if(d<nearest){nearest=d;material=pass->material[i];}
    }
    if(sTerrainMaterial!=material){terrain_gpu_flush(pass->emit);sTerrainMaterial=material;}
    terrain_gpu_emit(v,pass->emit);
}
