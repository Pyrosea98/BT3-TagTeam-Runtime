"""Round 135: the cards of the new fighters, the 2048-character tables and the rival books' file."""
import re, subprocess, tempfile
from pathlib import Path
P = Path(__file__).resolve().parents[2]
C = r'''
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "mod_r135_roster.h"
#include "mech_r129.h"
#include "wear_r133.h"
int main(void) {
    int c, t, j, n = 0;
    assert(R135_LAST_ID < 2048);
    assert(sizeof(kR135Cards) / sizeof(kR135Cards[0]) == R135_LAST_ID - R135_FIRST_ID + 1);
    for (c = R135_FIRST_ID; c <= R135_LAST_ID; c++) {
        const R135Card *k = r135_card(c); int any = 0;
        assert(k->id == c && k->twin >= 0 && k->twin < R135_FIRST_ID && k->owner <= c && k->costumes >= 1 && k->costumes <= 8);
        assert(k->tier >= 0 && k->tier < 16 && r135_at(k->owner, k->tier) == c && r135_card(k->owner)->tier == 0 && r135_card(k->owner)->owner == k->owner);
        assert(k->row + k->costumes <= (int)(sizeof(kR135Outfits) / sizeof(kR135Outfits[0])));
        for (t = 0; t < k->costumes; t++) {
            const R135Outfit *o = r135_outfit(c, t); int way = 0;
            if (!o) continue;
            any = 1; n++;
            assert(o->hp >= 30000 && o->hp <= 2000000 && o->file >= 30000 && o->file < 31000 && o->moves >= 0 && o->moves < R135_FIRST_ID);
            if (k->tier) assert(r135_outfit(k->owner, t)); /* a form needs its base in that outfit */
            for (j = 0; j < 4; j++) if (o->to[j] != 255) {
                int d = r135_resolve(c, o->to[j]);
                assert(d >= 0 && d != c && r135_form_ok(c, t, d));
                assert(o->down[j] == (r135_card(d)->tier < k->tier));
                if (r135_card(d)->tier < k->tier) way = 1;
            }
            assert(!k->tier || way); /* worn out, it always has somewhere to fall */
            if (k->tier) { assert(r135_form_ok(c, t, r135_down(c, t, 80)) && r135_down(c, t, 10) == k->owner); }
        }
        assert(any);
    }
    assert(r135_card(827) == 0 && r135_card(R135_LAST_ID + 1) == 0 && r135_twin(482) == 482 && r135_resolve(482, 226) == -1);
    assert(mech_r129_tier(159) == 4 && mech_r129_tier(482) == 0);
    assert(wear_r133_own_body(115, 0) == 1);
    printf("R135 cards ok: %d fighters, %d outfits\n", R135_LAST_ID - R135_FIRST_ID + 1, n);
    return 0;
}
'''
# the fusions of the new fighters (mod_r135_fusion.h): by saga, and only with a new one
FU = r'''#include <assert.h>
#include <stdio.h>
#include "mod_r135_fusion.h"
static void is(int a,int ta,int b,int tb,int s,int id,int t){int o=-1,r=r135_fu_pair(a,ta-1,b,tb-1,s,&o),q=r135_fu_pair(b,tb-1,a,ta-1,s,0);if(r!=id||q!=id||(id>=0&&o!=t-1)){printf("FAIL %d T%d + %d T%d seq %d: %d T%d (want %d T%d)\n",a,ta,b,tb,s,r,o+1,id,t);assert(0);}}
int main(void){enum{G=R135_ID_GOKU_SAGAS_SUPER,V=R135_ID_VEGETA_SAGAS_SUPER,K=R135_ID_VEGETA_KAIOKEN,VT=R135_ID_VEGETTO_WHAT_IF,GG=R135_ID_GOGETA_WHAT_IF,DB=R135_ID_GOKU_DEATH_BATTLE};
 int a,b,t,u,s,o,r,n=0;
 int GF=R135_ID_GOHAN_DEL_FUTURO_WHAT_IF,TF=R135_ID_TRUNKS_DEL_FUTURO_WHAT_IF,GO=R135_ID_GOTEN_WHAT_IF,GH=R135_ID_GOHAN_WHAT_IF,BL=R135_ID_GOKU_BLACK_WHAT_IF,BA=R135_ID_BABY_WHAT_IF;
 is(G,5,V,4,2,VT,3);is(G,5,V,5,2,VT,3);is(G,5,K,6,2,VT,4);is(G,5,58,1,2,R135_ID_GOKU_Y_SHIN_WHAT_IF,1);is(G,6,V,6,1,GG,3);is(DB,1,K,8,2,VT,5);is(DB,1,K,8,1,GG,4);
 is(1,1,K,1,2,VT,1);is(3,1,K,3,2,VT,2);is(3,1,K,3,1,GG,1);is(3,1,GH,2,2,R135_ID_GOKHAN,1);is(3,1,GH,3,2,R135_ID_GOKHAN,2);for(t=1;t<=7;t++)is(GO,t,R135_ID_TRUNKS_WHAT_IF,t,1,R135_ID_GOTENKS_WHAT_IF,t);
 is(GF,4,TF,3,2,R135_ID_GOHANKS_DEL_FUTURO_WHAT_IF,1);is(GF,6,TF,5,2,R135_ID_TRUHAN_WHAT_IF,1);is(BL,1,BA,3,2,R135_ID_BABY_VEGETTO_BLACK,1);is(BL,1,BA,4,2,R135_ID_BABY_VEGETTO_BLACK,2);
 /* and nothing else: another saga, another version of the same person */
 is(G,5,V,4,1,-1,0);is(G,1,V,1,2,-1,0);is(G,5,V,6,2,-1,0);is(G,5,423,1,2,-1,0);is(418,1,V,4,2,-1,0);is(3,1,V,4,2,-1,0);is(GO,4,44,1,1,-1,0);is(GO,4,484,1,1,-1,0);is(GO,6,R135_ID_TRUNKS_WHAT_IF,5,1,-1,0);is(GF,1,39,1,2,-1,0);is(BL,1,142,1,2,-1,0);is(BA,3,426,1,2,-1,0);is(GH,8,3,1,2,-1,0);
 is(3,1,34,1,2,-1,0);is(418,1,423,1,1,-1,0);is(46,1,44,1,1,-1,0);is(159,1,39,1,2,-1,0);is(426,1,142,1,2,-1,0);is(828,2,484,1,1,-1,0); /* roster with roster, and New Hope: as they were */
 for(a=0;a<=R135_LAST_ID;a++)for(b=R135_FIRST_ID;b<=R135_LAST_ID;b++)if(r135_card(b)->tier==0)for(t=0;t<8;t++)for(u=0;u<8;u++)for(s=1;s<=2;s++)if((r=r135_fu_pair(a,t,b,u,s,&o))>=0){n++;assert(r135_outfit(r,o)&&r135_card(r)->tier==0);assert(r==r135_fu_pair(b,u,a,t,s,0));
   if(r135_card(b))assert(r135_fu_has(b,u)&s);}
 printf("R135 fusions ok: %d pairs\n",n);return 0;}
'''
with tempfile.TemporaryDirectory() as d:
    s = Path(d) / 'a.c'; s.write_text(C); e = Path(d) / 'a'
    subprocess.check_call(['gcc', '-std=c99', '-Wall', '-Werror', '-Wno-unused-function', '-Wno-unused-variable', '-I', str(P / 'include'), str(s), '-o', str(e)])
    subprocess.check_call([str(e)])
    s.write_text(FU, encoding='utf-8')
    subprocess.check_call(['gcc', '-std=c99', '-Wall', '-Werror', '-Wno-unused-function', '-Wno-unused-variable', '-I', str(P / 'include'), str(s), '-o', str(e)])
    subprocess.check_call([str(e)])
# round 138: a multiplier over a power of thousands of B is a multiplier, not a jump to the limit
x = (P / 'include/mod_exhaustion_native.inc').read_text('utf-8', 'replace').replace('\r', '')
i = x.index('static long long r6_sat_add_pct'); fn = x[i:x.index('\n}\n', i) + 3]
i = x.index('long long Port_ActorEffectivePower(int actor) {'); body = x[i:x.index('\n}\n', i)]
assert not re.search(r'R6_POWER_MAX / (m1000|pct)|\(p \* ', body), 'the effective power multiplies without room'
with tempfile.TemporaryDirectory() as d:
    s = Path(d) / 'p.c'; e = Path(d) / 'p'
    s.write_text('#include <assert.h>\n#define R6_POWER_MAX 9000000000000000000LL\n' + fn + """
int main(void){long long B=1000000000000LL;
 assert(r6_sat_add_pct(5500*B,1000,1000)==11000*B);assert(r6_sat_add_pct(90000*B,19000,1000)==1800000*B); /* x2, x20 */
 assert(r6_sat_add_pct(2700000*B,66,100)==4482000*B);assert(r6_sat_add_pct(5400000*B,66,100)==8964000*B);
 assert(r6_sat_add_pct(110000*B,600,400)==275000*B);assert(r6_sat_add_pct(5400000*B,19000,1000)==R6_POWER_MAX);assert(r6_sat_add_pct(1000,500,1000)==1500);return 0;}
""")
    subprocess.check_call(['gcc', '-std=c99', '-Wall', '-Werror', str(s), '-o', str(e)]); subprocess.check_call([str(e)])
# no table by character is left at 1024: a fighter above it would be read or written outside
bad = []
for f in [*(P / 'include').glob('mod_*'), *(P / 'src').glob('plat_*.c'), *(P / 'src/gs').glob('mod_*'), P / 'src/fight_panels.c', *(P.parent / 'src/menu').glob('*.c'), *(P.parent / 'src/battle').glob('*.c')]:
    if f.suffix not in ('.c', '.h', '.inc'): continue
    for i, l in enumerate(f.read_text('utf-8', 'replace').split('\n'), 1):
        if re.search(r'(chara|cid|\bch|dest|said\w*|sVoiceWarned|sModelBroken|usedChara)\b *(\[|<|>=) *102[34]\b', l, re.I): bad.append('%s:%d %s' % (f.name, i, l.strip()[:120]))
assert not bad, bad
t = (P / 'include/mod_cpu_tactics_native.inc').read_text('utf-8', 'replace')
i = t.index('static void ct_r117_book_load'); b = t[i:t.index('static void ct_r117_book_save')]
assert "k=='#'" in b and b.index('fgetc') < b.index('fscanf'), 'the comment line must be skipped before the numbers'
assert 'RP_R134_CHARA*sizeof' in (P / 'include/mod_roster_presets.inc').read_text('utf-8', 'replace')
print('PASS r135 roster')
