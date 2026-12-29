# Deterministic mutants that MUST break the exact_loss identity or the A=0 vanishing.
from itertools import product
def survives(x,i,path,t):
    lim=min(i,t)
    for l in range(lim):
        if 2*l<len(path) and path[2*l]==x: return False
        if 2*l+1<len(path) and path[2*l+1]==x: return False
    return True
def alive(atom,i,path):
    return all(ell!=0 and survives(ell,i,path,d) for ell,d in atom)

def hit_gt(atom,i,path):   # correct: i < d
    sq=path[2*i] if 2*i<len(path) else None; cu=path[2*i+1] if 2*i+1<len(path) else None
    return any(i<d and (ell==sq or ell==cu) for ell,d in atom)
def hit_ge(atom,i,path):   # MUTANT: i <= d
    sq=path[2*i] if 2*i<len(path) else None; cu=path[2*i+1] if 2*i+1<len(path) else None
    return any(i<=d and (ell==sq or ell==cu) for ell,d in atom)

def scan(hitfn):
    L=[0,1,2,3]; bad=0; tot=0
    atoms=[((a,da),) for a in (1,2,3) for da in range(4)]
    atoms+=[((a,da),(b,db)) for a in (1,2,3) for b in (1,2,3) if a!=b for da in range(4) for db in range(4)]
    for path in product(L,repeat=6):
        for i in range(3):
            for atom in atoms:
                vi =1 if alive(atom,i,path) else 0
                vi1=1 if alive(atom,i+1,path) else 0
                li =1 if (alive(atom,i,path) and hitfn(atom,i,path)) else 0
                tot+=1
                if vi-vi1!=li: bad+=1
    return tot,bad

t,b=scan(hit_gt); print("correct  (i<d): failures=%d / %d"%(b,t))
t,b=scan(hit_ge); print("MUTANT (i<=d): failures=%d / %d  (must be >0)"%(b,t))
