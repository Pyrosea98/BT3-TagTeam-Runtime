#!/usr/bin/env python3
"""Round 202: a body that evolves (Cell, Freezer, Buu) never goes back to an earlier phase; nobody drops to his base to try another
branch; the Goku (Fin) that ends at Super Saiyan has no way past it; no armour against the Body Change."""
from pathlib import Path
import subprocess, sys, tempfile
P = Path(__file__).resolve().parents[2]
R = P.parent
rd = lambda p: p.read_text('utf-8', 'replace').replace('\r\n', '\n')
ex, ai, b8, hit = rd(P / 'include/mod_exhaustion_native.inc'), rd(P / 'include/mod_cpu_tactics_native.inc'), rd(P / 'src/plat_beta8.c'), rd(R / 'src/battle/btl_char_hit.c')
a = ex.index('        int norm = (!Port_IsBeta25()'); b = ex.index("        /* Round 115: the wear bar's look", a)
c0 = ex.index('            int targetDest = -1;\n', b); d0 = ex.index('                { extern int Port_LycheeGhostFixedForm', c0)
SRC = r'''
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#define PORT 1
struct M{int costume;};static struct M gm;static int gS[5],sFormDrainActive[1],sWearNoWay[1];
static struct M*BtlMember_GetActive(void*c){return &gm;}
static int ct_read(void*a,int b){return 90000;}static int BtlAct_GetCurrent(void*a){return 0;}
int Port_IsBeta25(void){return 0;} int Port_Beta25Tier(int a,int*b,int*c){return 0;} int Port_ModelFileOk(int a){return 1;} int Port_Setting(const char*a,int b){return b;}
static int BtlParam_GetSlotId(void*c,int s){return gS[s];}static int BtlParam_GetUnkAC(void*c){return gS[4];}
#include "wear_r133.h"
#include "mod_r165_wear.h"
#include "mod_cpu_form_tiers.inc"
int Port_Beta8FormSlotTargetForCostume(int c,int t,int s,int d){int r;if(!r135_card(c)||d==255)return d;r=r135_resolve(c,d);return r<0?255:r;}
/* the real code of the fall */
static int fall(int cid,int costume,int hpPct){struct M*m=&gm;int i=0,out=-1,guaranteed=1,bigHit=0;void*chr=0;char g[4];gm.costume=costume;sWearNoWay[0]=0;
''' + ex[a:b] + '\n if(!sFormDrainActive[0])return -1;\n' + ex[c0:d0] + r'''
 out=foundSlot;}
 return out<0?-1:Port_Beta8FormSlotTargetForCostume(cid,costume,out,gS[out]);}
static void slots(int a,int b,int c,int d,int def){gS[0]=a;gS[1]=b;gS[2]=c;gS[3]=d;gS[4]=def;}
int Port_R214Echo(int c,int k){return c==924&&k==0;}
int main(int n,char**v){int c,t,h,k=0,falls=0;static const int hp[]={10,30,45,70};
if(!v[1])freopen("/dev/null","w",stderr);
for(c=R135_FIRST_ID;c<=R135_LAST_ID;c++)for(t=0;t<r135_card(c)->costumes;t++){const R135Outfit*o=r135_outfit(c,t);if(!o)continue;slots(o->to[0],o->to[1],o->to[2],o->to[3],255);
 for(h=0;h<4;h++){int d=fall(c,t,hp[h]);k++;if(d>=0)falls++;if(d>=0&&wear_undoes(c,t,d)){printf("FAIL 202A: %d outfit %d health %d falls to %d\n",c,t+1,hp[h],d);return 1;}}}
assert(falls>200);
slots(255,255,228,226,255);assert(fall(1045,2,8)==1044&&fall(1045,2,70)==1044); /* the fight of the report */
slots(106,107,255,255,0);assert(fall(108,1,10)==107);
assert(wear_undoes(108,0,105)&&wear_undoes(107,0,106)&&!wear_undoes(108,0,107)&&!wear_undoes(6,0,3)&&!wear_undoes(4,5,3)&&wear_undoes(95,0,91)&&!wear_undoes(350,0,438)&&!wear_undoes(105,0,108));
printf("PASS 202A: %d falls looked at (%d happen): none goes back a phase of the body\n",k,falls);return 0;}
'''
with tempfile.TemporaryDirectory() as d:
    c = Path(d) / 't.c'; c.write_text(SRC, 'utf-8')
    r = subprocess.run(['gcc', '-w', '-I' + str(P / 'include'), str(c), '-o', d + '/t'], capture_output=True, text=True)
    if r.returncode: print('FAIL 202A'); print(r.stderr[-2500:]); sys.exit(1)
    r = subprocess.run([d + '/t'] + sys.argv[1:], capture_output=True, text=True); print(r.stdout.strip()); print(r.stderr, end='')
ok = ('if(wear_undoes(cur,cos,dst))return 0;' in ai and 'Port_Setting("cpu_base_detour",0)&&s->formAge>=spent' in ai and
      '||source==560)&&(target==5||target==6||target==200))return 255;' in b8 and 'if(source==560&&costume==5){p[0x99]=p[0x9a]=255;' in b8 and
      'Port_BodyChangeLeaps(by))return 0;' in hit)
print('PASS 202B: the CPU\'s rules, the end of that Goku (Fin) and the Body Change' if ok else 'FAIL 202B')
sys.exit(r.returncode or not ok)
