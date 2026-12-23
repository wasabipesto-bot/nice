# count, per prime power q <= 2048 (5 not dividing q), the members of non-singleton classes among box directions
from math import gcd
I=32
dirs=[(L,n) for L in range(1,I+1) for n in range(-I,I+1) if n!=0 and gcd(L,abs(n))==1]
def pp(q):
    for p in range(2,q+1):
        if q%p==0:
            while q%p==0: q//=p
            return (q==1, p)
tot_all=0; tot_ns=0; rows=[]
for q in range(2,2049):
    ok,p=pp(q)
    if not ok or p==5: continue
    cls={}
    for (L,n) in dirs:
        if n%p==0 or L%p==0: continue
        v=(-L*pow(n,-1,q))%q
        cls.setdefault(v,[]).append((L,n))
    m=sum(len(c) for c in cls.values()); ns=sum(len(c) for c in cls.values() if len(c)>1)
    tot_all+=m; tot_ns+=ns; rows.append((q,m,ns,max(len(c) for c in cls.values())))
print(len(dirs), len(rows), tot_all, tot_ns)
for r in rows[::25]: print(r)
print(rows[-5:])
