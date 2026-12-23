# Check of the coset factorisation used in Theorem B:
#   sum_{h = 0 mod b^v} |G^(h)| = prod_{top v digits} |mean g_j| * l1(G_low^)   and  l1(G^) <= sqrt(Q).
import cmath, random
random.seed(1)
def e(x): return cmath.exp(2j*cmath.pi*x)
ok=True
for b in (3,5,7):
  for m in (1,2,3):
    Q=b**m
    g=[[e(random.random()) for d in range(b)] for i in range(m)]
    G=[1]*Q
    for y in range(Q):
      p=1
      for i in range(m): p*=g[i][(y//b**i)%b]
      G[y]=p
    Gh=[sum(G[y]*e(-h*y/Q) for y in range(Q))/Q for h in range(Q)]
    l1=sum(abs(x) for x in Gh)
    if l1>Q**0.5+1e-9: ok=False
    for v in range(m+1):
      lhs=sum(abs(Gh[h]) for h in range(0,Q,b**v))
      mean_top=1
      for i in range(m-v,m): mean_top*=abs(sum(g[i])/b)
      Ql=b**(m-v)
      Gl=[1]*Ql
      for y in range(Ql):
        p=1
        for i in range(m-v): p*=g[i][(y//b**i)%b]
        Gl[y]=p
      l1low=sum(abs(sum(Gl[y]*e(-h*y/Ql) for y in range(Ql))/Ql) for h in range(Ql))
      if abs(lhs-mean_top*l1low)>1e-9: ok=False; print("coset fails",b,m,v,lhs,mean_top*l1low)
print("all checks passed" if ok else "FAILURES")
