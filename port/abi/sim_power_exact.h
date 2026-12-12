#ifndef SIM_POWER_EXACT_H
#define SIM_POWER_EXACT_H
#include <stdint.h>
#include <stddef.h>
/* Base training stays int64. Effective power is a separate unsigned128 value.
   No compiler128 division/runtime or floating approximation of the saved base. */
typedef struct {uint64_t hi,lo;} SpPower;
static SpPower sp_mul64(uint64_t a,uint64_t b){
 uint64_t a0=(uint32_t)a,a1=a>>32,b0=(uint32_t)b,b1=b>>32;
 uint64_t w0=a0*b0,t=a1*b0+(w0>>32),w1=(uint32_t)t,w2=t>>32;
 w1+=a0*b1;
 SpPower p={a1*b1+w2+(w1>>32),(w1<<32)|(uint32_t)w0};return p;
}
/* d <= INT64_MAX: remainder*2+bit fits uint64 throughout. */
static SpPower sp_div64(SpPower n,uint64_t d){
 SpPower q={0,0};uint64_t r=0;int bit;
 if(!d)return q;
 for(bit=127;bit>=0;--bit){
  r=(r<<1)|((bit>=64?n.hi>>(bit-64):n.lo>>bit)&1u);
  if(r>=d){r-=d;if(bit>=64)q.hi|=(uint64_t)1<<(bit-64);else q.lo|=(uint64_t)1<<bit;}
 }
 return q;
}
static SpPower sp_effective(int64_t trained,int64_t form,int64_t anchor){
 if(trained<1)trained=1;if(form<1)form=1;if(anchor<1)anchor=1;
 SpPower p=sp_div64(sp_mul64((uint64_t)trained,(uint64_t)form),(uint64_t)anchor);
 if(!p.hi&&!p.lo)p.lo=1;return p;
}
static unsigned sp_div10(SpPower*p){
 uint32_t w[4]={(uint32_t)(p->hi>>32),(uint32_t)p->hi,(uint32_t)(p->lo>>32),(uint32_t)p->lo};
 uint64_t r=0;int i;
 for(i=0;i<4;i++){uint64_t v=(r<<32)|w[i];w[i]=(uint32_t)(v/10);r=v%10;}
 p->hi=((uint64_t)w[0]<<32)|w[1];p->lo=((uint64_t)w[2]<<32)|w[3];return(unsigned)r;
}
static void sp_format(SpPower n,char*out,size_t cap){
 char rev[40];size_t count=0,i,at=0;
 do{rev[count++]=(char)('0'+sp_div10(&n));}while((n.hi||n.lo)&&count<sizeof(rev));
 if(!cap)return;
 for(i=count;i>0;i--){if(at+1<cap)out[at++]=rev[i-1];if(i>1&&(i-1)%3==0&&at+1<cap)out[at++]=' ';}
 out[at]=0;
}
#endif
