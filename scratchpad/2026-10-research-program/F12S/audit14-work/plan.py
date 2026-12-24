import os,re,hashlib,sys,json
B='.'
def h(p): return hashlib.sha256(open(p,'rb').read()).hexdigest()
# module -> ivory path (priority: r9, r8, r7, r6 src; package)
mods={}
for d,kind in [('r6-work/src','r6'),('r7-work/src','r7'),('r8-work/src','r8'),('r9-work/src','r9')]:
    for f in os.listdir(d):
        if f.endswith('.lean'): mods[f[:-5]]=(os.path.join(d,f),f,kind)
pk='conj12s'
for root,_,fs in os.walk(pk):
    for f in fs:
        if not f.endswith('.lean'): continue
        p=os.path.join(root,f); rel=os.path.relpath(p,pk)
        if rel.startswith('Lumen/'): mods.setdefault(f[:-5],(p,f,'pkg'))
        elif rel.startswith('Generated/'): mods.setdefault(f[:-5],(p,f,'pkg'))
        elif rel.split('/')[0] in ('F12S','WeylTop','F12') or rel=='WeylTop.lean':
            mods.setdefault(rel[:-5].replace('/','.'),(p,rel,'pkg'))
def imps(p):
    return [l.split()[1] for l in open(p) if l.startswith('import ')]
targets=sys.argv[1:]
order=[];seen={};ext=set()
def visit(m):
    if m in seen: return
    seen[m]=1
    if m not in mods: ext.add(m); return
    for i in imps(mods[m][0]): visit(i)
    order.append(m)
for t in targets: visit(t)
# mathlib-free?
mf={}
for m in order:
    ii=imps(mods[m][0])
    mf[m]= all((i in mods and mf.get(i,False)) for i in ii)
ev={}
for l in open('audit14-work/eventeo-src-sha-now.txt'):
    a,b=l.split(); ev[b]=a
r8={}
for l in open('audit14-work/r8audit-order.txt'):
    p=l.split(); r8[p[0]]=p[3]
out=[]
stat={'take':0,'build':0}
for m in order:
    p,rel,kind=mods[m]; s=h(p)
    take = kind in ('pkg','r6') and r8.get(m)==s
    if take: stat['take']+=1
    else: stat['build']+=1
    evs=ev.get(os.path.basename(p)) if kind!='pkg' else None
    out.append((m,rel,kind,'F' if mf[m] else 'M',s,take,evs))
json.dump(out,open('audit14-work/plan.json','w'))
print(len(order),'modules; external',sorted(ext)); print(stat)
bad=[o for o in out if o[6] and o[6]!=o[4]]; print('eventeo sha mismatch',[b[0] for b in bad])
print('F modules',sum(1 for o in out if o[3]=='F' and not o[5]),'M to build',sum(1 for o in out if o[3]=='M' and not o[5]))
print('take but not in r8 by sha:', [o[0] for o in out if o[2] in('pkg','r6') and not o[5]][:80])
