"""CPU brain metrics from game.log (Round 28c). Usage: python -I cpu_log_check.py <game.log or fight excerpts...>
Fights are split on 'cpu fight: start' / 'cpu report: ---- end' lines; excerpt files count as one fight each."""
import re,sys
def split(lines):
    fights,cur=[],[]
    for l in lines:
        if 'bt3: cpu fight: start' in l or 'cpu report: ---- end' in l:
            if cur and any('cpu ' in x for x in cur): fights.append(cur)
            cur=[]
        cur.append(l)
    if cur and any('cpu style' in x or 'cpu brain' in x for x in cur): fights.append(cur)
    return fights
def c(f,p): r=re.compile(p); return sum(1 for l in f if r.search(l))
def metrics(f):
    m={}
    m['combos started']=c(f,r'cpu combo: actor\d+ starts')
    m['combos landed']=c(f,r'cpu combo: actor\d+ lands')
    m['combos dropped']=c(f,r'cpu combo: actor\d+ drops')
    m['dropped at step 1']=c(f,r'drops .* at step 1')
    m['Blast 1 slot1']=c(f,r'uses Blast 1 slot0')+c(f,r'breaks out with Blast 1 slot0')
    m['Blast 1 slot2']=c(f,r'uses Blast 1 slot1')+c(f,r'breaks out with Blast 1 slot1')
    m['Blast 2 landed']=c(f,r'Blast 2 \(slot\d\) landed'); m['Blast 2 missed']=c(f,r'Blast 2 \(slot\d\) missed')
    m['Ultimate landed']=c(f,r'Ultimate \(slot4\) landed'); m['Ultimate missed']=c(f,r'Ultimate \(slot4\) missed')
    m['MAX POWER spent']=c(f,r'spends MAX POWER'); m['MAX POWER faded']=c(f,r'MAX POWER faded')
    m['reads']=c(f,r"reads actor\d+'s attack"); m['combo rescues']=c(f,r'combo rescue:')
    m['ki volleys']=c(f,r'fires a ki volley|charged ki blast')
    m['ki recharges logged']=c(f,r'rebuilds its ki reserve')
    stuck=0;last={}
    for l in f:
        x=re.search(r'(actor\d+) rebuilds its ki reserve \((\d+)\)',l)
        if x:
            if last.get(x.group(1))==x.group(2): stuck+=1
            last[x.group(1)]=x.group(2)
    m['recharges with ki unchanged']=stuck
    m['target lines']=c(f,r'cpu target:'); m['target not closest']=c(f,r'cpu target:.*\((?!closest)')
    m['ki recharges real (28c)']=c(f,r'recharged ki \d+ -> \d+')
    mp=[(int(x),int(y)) for l in f for x,y in re.findall(r'enters MAX POWER with (\d+) ki \(ultimate costs (\d+)\)',l)]
    m['MAX POWER entered / short of ultimate ki']='%d / %d'%(len(mp),sum(1 for k,u in mp if k<u)) if mp else '-'
    ds=[int(x) for l in f for x in re.findall(r'cpu combo: actor\d+ starts .*\(d=(\d+)',l)]
    m['combo start distance avg']=round(sum(ds)/len(ds),1) if ds else '-'
    m['step-ins (report)']=sum(int(x) for l in f for x in re.findall(r'step-ins (\d+)',l)) or '-'
    m['cornered']=c(f,r'cpu cornered: actor\d+ surrounded'); m['tokens wait']=c(f,r'cpu tokens:')
    m['hitches']=c(f,r'bt3: hitch:'); m['reports']=c(f,r'cpu report: actor')
    low=[int(x) for l in f for x in re.findall(r'\(low ki (\d+)\)',l)]
    m['max low-ki skips (report)']=max(low) if low else '-'
    return m
def main(paths):
    fights=[]
    for p in paths:
        ls=open(p,encoding='utf-8',errors='replace').read().splitlines()
        fs=split(ls); fights+=fs if len(fs)>1 else [ls]
    ms=[metrics(f) for f in fights]
    keys=list(ms[0].keys())
    print('| metric | '+' | '.join('fight %d'%(i+1) for i in range(len(ms)))+' |')
    print('|---|'+'---|'*len(ms))
    for k in keys: print('| %s | %s |'%(k,' | '.join(str(m[k]) for m in ms)))
if __name__=='__main__': main(sys.argv[1:])
