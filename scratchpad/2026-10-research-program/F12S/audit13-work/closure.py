import re,os,sys,hashlib
R='.'
def path(mod):
    if mod.startswith('R8'): return 'r8-work/src/%s.lean'%mod
    if mod.startswith('R6'): return 'r6-work/src/%s.lean'%mod
    p='conj12s/'+mod.replace('.','/')+'.lean'
    if os.path.exists(p): return p
    for d in ('Lumen','Generated'):
        p='conj12s/%s/%s.lean'%(d,mod)
        if os.path.exists(p): return p
    return None
ext=set(); order=[]; seen=set()
def visit(m):
    if m in seen: return
    seen.add(m)
    p=path(m)
    if p is None: ext.add(m); return
    for l in open(p):
        mm=re.match(r'^import\s+(\S+)',l)
        if mm: visit(mm.group(1))
    order.append((m,p))
for root in sys.argv[1:]: visit(root)
with open('audit13-work/closure.txt','w') as f:
    for m,p in order:
        f.write('%s %s %s\n'%(m,p,hashlib.sha256(open(p,'rb').read()).hexdigest()))
print(len(order),'local modules; external roots:',sorted({e.split('.')[0] for e in ext}))
print(sorted(e for e in ext if not e.startswith('Mathlib')))
