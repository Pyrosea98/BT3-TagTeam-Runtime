#!/usr/bin/env python3
"""Round 133: which forms wear out. The real classification of mod_exhaustion_native.inc for every id, and wear_r133.h."""
from pathlib import Path
import subprocess, sys, tempfile
P = Path(__file__).resolve().parents[2]
t = (P / 'include/mod_exhaustion_native.inc').read_text('utf-8', 'replace').replace('\r\n', '\n')
a = t.index('        int norm = (!Port_IsBeta25()')
b = t.index('        { /* Round 133: no lower form to fall to', a)
body = t[a:b].replace('int ki = ct_read(g, 12);', '').replace('int act = BtlAct_GetCurrent(chr);', '')
SRC = '''#include <stdio.h>
#include <assert.h>
int Port_IsBeta25(void){return 0;} int Port_Beta25Tier(int a,int*b,int*c){return 0;} int Port_ModelFileOk(int a){return 1;} int Port_Setting(const char*a,int b){return b;}
#include "wear_r133.h"
#include "mod_r165_wear.h"
#include "mod_cpu_form_tiers.inc"
static int sFormDrainActive[1];
static int drains(int cid,int costume){struct{int costume;}mm={costume},*m=&mm;int i=0;
%s
return sFormDrainActive[0];}
int main(void){static const int no[]={91,94,112,114,115,116,117,291,292,293,294,295,298,299,519,520,521,801,802,804},yes[]={4,5,6,10,38,54,95,108,143,172,199,200,217,230,241,307,308,350,455,613,614,736,795};int k,n=0;
for(k=0;k<(int)(sizeof no/sizeof *no);k++)if(drains(no[k],0)){printf("FAIL 133J: %%d wears\\n",no[k]);return 1;}
for(k=0;k<(int)(sizeof yes/sizeof *yes);k++)if(!drains(yes[k],0)){printf("FAIL 133J: %%d does not wear\\n",yes[k]);return 1;}
for(k=0;k<1024;k++)n+=drains(k,0);printf("PASS 133J: the Buu, fifth forms and King Cold do not wear; %%d forms still do\\n",n);
{int none[4]={255,255,-1,188},up[4]={116,255,255,255},uf[4]={43,0,0,0},ut[4]={4,-1,-1,-1},dn[4]={255,306,255,255},df[4]={0,62,0,0},dt[4]={-1,1,-1,-1},z[4]={0,0,0,0},m1[4]={-1,-1,-1,-1};
assert(!wear_r133_way_down(188,0,-1,none,z,m1,4));assert(!wear_r133_way_down(115,43,3,up,uf,ut,4));assert(wear_r133_way_down(307,62,2,dn,df,dt,4));assert(wear_r133_way_down(9,0,-1,dn,z,m1,4));puts("PASS 133K: nowhere or only upwards: no wear; a lower form: wear");}
return 0;}
''' % body
with tempfile.TemporaryDirectory() as d:
    c = Path(d) / 't.c'; c.write_text(SRC, 'utf-8')
    r = subprocess.run(['gcc', '-w', '-DPORT', '-I' + str(P / 'include'), str(c), '-o', d + '/t'], capture_output=True, text=True)
    if r.returncode:
        print('FAIL 133J'); print(r.stderr[-2000:]); sys.exit(1)
    r = subprocess.run([d + '/t'], capture_output=True, text=True); print(r.stdout.strip()); print(r.stderr, end='')
ok = 'cid == 307) { toSsj1 = 306; toBase = 170; }' in t and 'if (guaranteed) sWearNoWay[i] = cid + 1;' in t and 'if (guaranteed ||' in t
print('PASS 133L: the end of the bar always leads somewhere' if ok else 'FAIL 133L')
sys.exit(r.returncode or not ok)
