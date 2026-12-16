import json, random, math, sys
sys.path.insert(0,'.')
import gen
random.seed(7)
meta=json.load(open('meta.json'))
sel=[]; bym={}
for i,d in enumerate(meta):
    ln=i+1
    if not ((163<=ln<=260) or (277<=ln<=306)): continue
    bym.setdefault(d['label'],[]).append(d)
for lab,ds in bym.items():
    byc={}
    for d in ds:
        for g,Q,t,A in d['rels']: byc.setdefault((g,Q,abs(t)),[]).append(d)
    pick={}
    for c in sorted(byc):
        d=random.choice(byc[c]); pick[d['x']]=d
    ds2=sorted(pick.values(), key=lambda d:d['x'])[:4]
    sel+=ds2
# two new moduli 2^5*3^11*H
for H in (2683,2693):
    m=2**5*3**11*H; fm=gen.factor(m); cd=gen.class_digits(m,fm); ds=gen.divisors(fm)
    byc={}
    for x in cd:
        for rel in cd[x]: byc.setdefault((rel[0],rel[1],abs(rel[2])),[]).append(x)
    xs=sorted({random.choice(v) for c,v in sorted(byc.items())})[:4]
    for x in xs:
        Bs=[gen.bound_Bp(m,fm,x,*rel,ds=ds) for rel in cd[x]]
        Bv=[B for B,D,c in Bs if B is not None]; L=(m+5)//5
        nmax=L+10 if not Bv else min(L+10, max(-(-m//10), math.ceil(min(Bv)))+20)
        sel.append({"label":f"2^5*3^11*{H}","m":m,"x":x,"rels":cd[x],"nmax":nmax,"B":[(str(B),D,c) for B,D,c in Bs]})
open('jobs2.in','w').write("".join(f"{d['m']} {d['x']} {d['nmax']}\n" for d in sel))
json.dump(meta+[d for d in sel if d['label'].startswith('2^5')], open('meta2.json','w'))
print(len(sel))
