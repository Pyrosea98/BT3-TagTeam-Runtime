// Geometry generated from preparar_escena.py. Coordinates are normalized.
struct EsenciaPlume {float x,y,height;};
struct EsenciaBolt {float x0,y0,x1,y1,start;unsigned seed;};
struct EsenciaCharge {float x,y,start;int r,g,b;};
static constexpr EsenciaPlume kPlumes[]={
    {0.0440f,0.4550f,0.2400f},
    {0.1480f,0.6150f,0.1500f},
    {0.7130f,0.7250f,0.1100f},
    {0.9490f,0.5760f,0.2800f}
};
static constexpr EsenciaBolt kBolts[]={
    {0.1900f,0.0400f,0.3200f,0.5200f,0.6200f,15},
    {0.8800f,0.0200f,0.7600f,0.4900f,2.5500f,63},
    {0.6600f,0.0100f,0.7400f,0.3100f,4.6200f,37},
    {0.3200f,0.0300f,0.2000f,0.4600f,6.3000f,125}
};
static constexpr EsenciaCharge kCharges[]={
    {0.2860f,0.2760f,0.8300f,136,255,73},
    {0.4570f,0.2260f,1.5700f,106,200,255},
    {0.5620f,0.3670f,2.6700f,209,114,255},
    {0.2290f,0.6060f,3.4500f,224,112,255},
    {0.4630f,0.6270f,4.6300f,162,255,109},
    {0.6360f,0.5110f,5.4300f,255,102,210}
};
