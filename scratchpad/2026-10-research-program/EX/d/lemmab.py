# Independent sanity check of Lemma B of EX/CONDITIONAL.md (referee EX-D).
# Grid sups under-estimate true sups, so this is a check, not a proof.
import cmath, math, random, sys
def e(x): return cmath.exp(2j*math.pi*x)
def run(b, v, eps, tg=40):
    vh=[sum(v[d]*e(-h*d/b) for d in range(b))/b for h in range(b)]
    spec=[h for h in range(b) if abs(vh[h])>=eps]; k=len(spec); rho=eps/math.pi
    def dist(x): return abs(x-round(x))
    B=[x for x in range(b) if all(dist(h*x/b)<=rho for h in spec)]
    s=[sum(v[(d-x)%b] for x in B)/len(B) for d in range(b)]
    r=[v[d]-s[d] for d in range(b)]
    def mean_ch(f,beta): return abs(sum(f[d]*e(-beta*d) for d in range(b))/b)
    Fr=max(mean_ch(r,(j+t/tg)/b) for j in range(b) for t in range(tg+1))
    Ws=sum(max(mean_ch(s,(j+t/tg)/b) for t in range(tg+1)) for j in range(b))
    bndB=b*(rho/2)**k; bndW=(4+math.log(b))*(2*math.pi/eps)**(eps**-2/2); bndF=2*eps*(6+2*math.log(1/eps))
    ok = len(B)>=bndB and Ws<=bndW and Fr<=bndF and k<=eps**-2 and max(abs(x) for x in s)<=1+1e-12
    return ok,k,len(B),bndB,Ws,Fr,bndF
random.seed(7)
for b in (31,61):
  for name in ("random","onechar","interval","1_D e(psi)"):
    for eps in (0.5,0.3):
      if name=="random": v=[e(random.random()) for _ in range(b)]
      elif name=="onechar": v=[e(5*d/b) for d in range(b)]
      elif name=="interval": v=[1 if d<b//3 else 0 for d in range(b)]
      else:
        D=set(random.sample(range(b),b//5)); v=[e(random.random()) if d in D else 0 for d in range(b)]
      print(b,name,eps,run(b,v,eps)); sys.stdout.flush()
