"""Round 133: what the exam's crashes left. 133M an outfit the stock fighter lacks, 133N a body without its root,
133O a chain of effects too long, 133P what the exam left on."""
import re,sys
from pathlib import Path
R=Path(__file__).resolve().parents[3]
def src(p): return (R/p).read_text('utf-8','replace').replace('\r\n','\n')
bad=0
def check(name,ok):
    global bad
    print(name,'PASS' if ok else 'FAIL'); bad+=not ok
b8=src('port/src/plat_beta8.c'); f=b8[b8.index('int Port_Beta8ResolveFile('):]; f=f[:f.index('\n}')]
check('133M a fifth outfit never reaches the animation files',
      'kind==0&&costume>=4' in f and 'Port_Beta8ResolveFile(chara,0,damaged,0,stock_id-costume)' in f and f.index('mapped>=0')<f.index('costume>=4'))
g=src('src/sys/gfxm_e_b.c'); e=g[g.index('void *Port_ModelNodeEnsure('):]; e=e[:e.index('\n}')]
s=g[g.index('void ObjShadow_LoadProg(ObjMdlObj *obj'):]; s=s[:s.index('\n}')]
check('133N the root is made when a body lacks it, and the shadow asks first',
      'if(id==0&&n>0)' in e and 0<s.find('BtlObj_GetNode(obj, 0) == NULL')<s.find('Mtx_InverseRT('))
v=src('src/battle/eft_v_c.c'); p=v[v.index('void EftLink_Place('):]; p=p[:p.index('\n}')]
check('133O with the pool empty a chain without end stops',bool(re.search(r'if \(n == NULL\) \{.*?if \(count > 4096\.0f\) \{\s*break;',p,re.S)))
t=src('port/include/mod_r133_tactics.inc')
check('133P punish and tag off, the other three on','static const int on[5]={0,1,1,1,0};' in t and 'Port_Setting(n[k],on[k])' in t)
sys.exit(bad!=0)
