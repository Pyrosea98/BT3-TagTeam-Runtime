"""Round 217: Beerus with the percentages (60) is on the grid from the start, right before the one of Super (429), on a new save too.
He used to be a Dragon Ball wish and nobody saw him until it was granted. Keep this check when the wishes or the grid change."""
from pathlib import Path
import re, subprocess, tempfile
r = Path.cwd()
late = (r / 'src/sys/late_a.c').read_text(encoding='utf-8', errors='surrogateescape')
sel = (r / 'port/include/mod_select_game.inc').read_text(encoding='utf-8', errors='surrogateescape')
def cut(s, head):
    a = s.index(head); i = s.index('{', a) + 1; depth = 1
    while depth: depth += (s[i] == '{') - (s[i] == '}'); i += 1
    return s[a:i]
grid = (r / 'src/battle/view_a_e.c').read_text(encoding='utf-8', errors='surrogateescape')
assert 'id==60&&!Port_IsBeta25())return 1' in cut(grid, 'static s32 Port_GridCharaUnlocked(s32 id)'), 'the stock grid asks the save for Beerus (60) again'
fixed = re.search(r'static const int ids\[\]=\{(115,[^}]*)\}', sel).group(1).split(',')
assert '60' in fixed, 'Beerus (60) left the fixed cells of the grid'
code = '''#include <assert.h>
#include <string.h>
#include <stdlib.h>
#include "mod_select.h"
#include "roster_era_order.h"
typedef struct {int id,formCount,form[7];}TsCell;
#include "mod_select_catalog.h"
static TsCell sMsCatalog[MS_ROSTER];
static int Port_Beta8StockAlias(int id){(void)id;return -1;}
static unsigned save[64],*gSaveData=save;
#define SAVE_CHARA_WORD(s,b) (s)[(b)/32]
#define SAVE_CHARA_MASK(b) (1u<<((b)%32))
typedef struct {int kind,value;} WishEntry;
static const WishEntry wishes[1]={{1,60}};
static int Port_Setting(const char*n,int d){(void)n;return d;}
static int Port_AchievementAsked(int i){(void)i;return 0;}
typedef struct {unsigned long long stageBits;} Stages;
/* FUNCTIONS */
int main(void){static MsView v;int i,a=-1,b=-1;WishEntry w={1,60},z={1,164};
 setenv("BT3_ESENCIA_INTERFACE","1",1);
 assert(Port_WishCharaOpen(60)&&Port_WishCharaOpen(429)&&!Port_WishCharaOpen(164)); /* a new save: the others are still wishes */
 assert(Wish_Owned(&w)&&!Wish_Owned(&z));
 for(i=40;i<700;i++){v.roster[v.roster_count]=i;sMsCatalog[v.roster_count++].id=i;}
 ms_sort_catalog(&v);
 for(i=0;i<v.roster_count;i++){if(v.roster[i]==60)a=i;if(v.roster[i]==429)b=i;}
 assert(a>=0&&b==a+1);return 0;}
'''
owned = cut(late, 'static int Wish_Owned(const WishEntry *w)').replace('gSaveData->stageBits', '((Stages*)gSaveData)->stageBits')
code = code.replace('/* FUNCTIONS */', '\n'.join([cut(late, 'static int Wish_CharBit(int id)'), cut(late, 'int Port_WishCharaOpen(int id)'), owned, cut(sel, 'static int ms_roster_key('), cut(sel, 'static void ms_sort_catalog(')]))
with tempfile.TemporaryDirectory() as t:
    p = Path(t); (p / 't.c').write_text(code, encoding='utf-8', errors='surrogateescape')
    subprocess.run(['cc', '-std=gnu99', '-w', '-Iport/include', str(p / 't.c'), '-o', str(p / 't')], check=True)
    subprocess.run([str(p / 't')], check=True)
print('PASS Beerus (60) open on a new save, right before 429')
