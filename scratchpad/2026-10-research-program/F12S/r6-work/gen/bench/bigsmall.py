# evaluate the big/small split of the N4 class sums: added bill for (K big PRIM directions, eps = K-th largest C)
import json, sys
sys.path.insert(0, '..')
import gen69 as G
from fractions import Fraction as Fr
from math import gcd
rs=[json.loads(l) for l in open(sys.argv[1])]
cd=G.class_data()
smax_exact={q:max([1]+[0]) for q in G.PP}
for (q, ent, groups) in cd:
    import collections
    cnt=collections.Counter(v for v,_ in ent)
    smax_exact[q]=max(cnt.values())
def run(r, K, crude):
    C=[e['C'] for e in r['dirs']]; th=r['th']
    order=sorted(range(len(C)), key=lambda i:-C[i])
    big=set(order[:K]); eps=C[order[K]] if K<len(C) else 0
    worst=Fr(0); bill_old=Fr(0); bill_new=Fr(0); maxG=0
    for (q, ent, groups), Hq in zip(cd, r['H']):
        # big sums per class
        cls={}
        for v,di in ent:
            L,n=G.DIRS[di]; i=G.PIDX[(L,abs(n))]
            if i in big: cls[v]=cls.get(v,0)+C[i]
        Gm=max(cls.values()) if cls else 0
        sm = 64*(-(-32//q)) if crude else smax_exact[q]
        Hn=max(th, Gm+sm*eps)
        lp=Fr(G.LP[G.minfac(q)],256)
        bill_old+=Fr(max(Hq-th,0),G.DS)*lp; bill_new+=Fr(max(Hn-th,0),G.DS)*lp
    return float(bill_new-bill_old)
for k in range(len(rs)):
    if k not in (0,31,188,4,10,50,100,150): continue
    r=rs[k]
    print(k, (r['g'],r['d'],r['Q'],r['t']), 'mu %.5f'%(r['mu']/2**64), ' '.join('K%d:%.2e/%.2e'%(K, run(r,K,True), run(r,K,False)) for K in (16,32,64,128)))
