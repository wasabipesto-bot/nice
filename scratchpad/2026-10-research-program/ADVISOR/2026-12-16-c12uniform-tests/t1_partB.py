"""t1: advisor Part B. For each long end: primitive Q X = g m A + tau (Q<=30, centred mod g*m, gcd(Q,A)=1),
choose minimal Q*|tau| ; test (S): g in {3,4,7,8,9}, Q<=4, 0<|tau|<=8d ; rational cube tau/Q ; law (16): 2Q + (E/m)|tau| <= g."""
import sys
from math import gcd
from fractions import Fraction
from collections import Counter
def icbrt(n):
    s=-1 if n<0 else 1; n=abs(n); r=round(n**(1/3))
    for c in (r-1,r,r+1):
        if c>=0 and c**3==n: return s*c
    return None
def is_cube(fr):
    return icbrt(fr.numerator) is not None and icbrt(fr.denominator) is not None
S=Counter(); cube=Counter(); law=Counter(); ex=[]
for path in sys.argv[1:]:
  for ln in open(path):
    if not ln.startswith('E'): continue
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x);E=int(e)
    g=gcd(x*x,m); d=gcd(x**3,m); X=x**3; M=g*m
    best=None
    for Q in range(1,31):
        t=(Q*X)%M; t=t-M if t>M//2 else t
        A=(Q*X-t)//M
        if gcd(Q,A)!=1: continue
        if t==0: continue
        if best is None or Q*abs(t)<best[0]*abs(best[1]): best=(Q,t)
    Q,t=best
    s_ok = g in (3,4,7,8,9) and Q<=4 and abs(t)<=8*d
    c_ok = is_cube(Fraction(t,Q))
    l_ok = 2*Q+(E/m)*abs(t) <= g+1e-9
    key=path.split('/')[-1]
    S[(key,s_ok)]+=1; cube[(key,c_ok)]+=1; law[(key,l_ok)]+=1
    if not s_ok or not l_ok: ex.append((key,m,x,s,E,round(E/m,4),g,d,Q,t,c_ok,s_ok,l_ok))
print('S holds:',sorted(S.items())); print('tau/Q rational cube:',sorted(cube.items())); print('law (16):',sorted(law.items()))
print('exceptions (first 60):'); 
for r in ex[:60]: print(r)
print('n exceptions',len(ex)); 
print(Counter((r[0],r[6],r[8],r[9],r[10],r[11],r[12]) for r in ex).most_common(30))
