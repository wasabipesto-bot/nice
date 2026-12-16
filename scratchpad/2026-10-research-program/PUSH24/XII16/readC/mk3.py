import json, math, sys
sys.path.insert(0,'.')
import gen
T=10**11; sel=[]
for (G,p1) in ((8,11),(9,7),(3,7),(4,7)):
    P=gen.prime_near(T//(G*p1),2); m=G*p1*P; fm=gen.factor(m); cd=gen.class_digits(m,fm); ds=gen.divisors(fm)
    for x in sorted(cd):
        Bs=[gen.bound_Bp(m,fm,x,*rel,ds=ds) for rel in cd[x]]
        Bv=[B for B,D,c in Bs if B is not None]; L=(m+5)//5
        nmax=L+10 if not Bv else min(L+10, math.ceil(min(Bv))+20)
        sel.append({"label":f"{G}*{p1}*P(1e11)","m":m,"x":x,"rels":cd[x],"nmax":nmax,"B":[(str(B),D,c) for B,D,c in Bs]})
open('jobs3.in','w').write("".join(f"{d['m']} {d['x']} {d['nmax']}\n" for d in sel))
json.dump(sel, open('meta3.json','w'))
for d in sel: print(d['label'], d['m'], d['x'], [r[:3] for r in d['rels']], d['nmax'])
