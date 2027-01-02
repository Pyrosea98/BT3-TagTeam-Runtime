"""Round 133e: the fights that stood still and the motions that were missing. 133R a change left behind is finished by
the loader, 133S the dodges ask first, 133T one collapse at a time, 133U a stand-in for a missing motion."""
import re,sys
from pathlib import Path
R=Path(__file__).resolve().parents[3]
def src(p): return (R/p).read_text('utf-8','replace').replace('\r\n','\n')
bad=0
def check(name,ok):
    global bad
    print(name,'PASS' if ok else 'FAIL'); bad+=not ok
c=src('src/battle/btl_char_ctl_b.c'); t=c[c.index('static void Port_StrandTick('):]; t=t[:t.index('\n}')]
u=c[c.index('void BtlChange_Update(void) {'):]; u=u[:u.index('\n}')]
m=src('src/battle/btl_char_mgr.c')
check('133R finished through the loader, not over a Story scene nor paused',
      'Port_StoryChapter() >= 0 && Port_StorySceneOwns(cur->player)' in t and 'BATTLE_FLAG_PAUSE' in t and
      0<t.find('sStrandAct = sStrandAsked')<t.rfind('q->state = BTL_CHANGE_READY') and
      0<u.find('Port_StrandTick(q)')<u.find('q->state = BTL_CHANGE_IDLE') and 'sStrandAct=0xEC' in u and
      'switch (loadedAct) {' in m and 'Port_StrandLoaded(side)' in m)
e=src('port/include/mod_exhaustion_native.inc'); k=src('port/include/r26_mechanics.inc')
check('133S both dodges ask before vanishing',all(x.count('BtlAct_Request(dc, 36)')==x.count('if (Port_MayVanish(dc, defSide)) BtlAct_Request(dc, 36)')==1 for x in (e,k)))
check('133T one collapse at a time',len(re.findall(r'sCollapseHold\[i\] == 0',e))==2 and 'sCollapseSame[i] >= 3 ? 1800 : 90' in e)
b=src('src/battle/bobj_a.c')
check('133U a missing motion gets a stand-in, a blank Story clip does not',
      'l->data == NULL && obj->type == 0' in b and 'if (Port_StoryGameplayBankForObject(from, anim)) return NULL;' in b and b.count('= Port_AnimStandIn(')==2)
f=src('src/battle/btl_act_f.c'); p=f[f.index('static s32 Port_RushLoaded('):]; p=p[:p.index('\n}')]
check('133V two alone: a rival out of the sequence is not waited for','BtlChar_GetCount() <= 2) {' in p and 'chr->actionFrame < 45' in p)
sys.exit(bad!=0)
