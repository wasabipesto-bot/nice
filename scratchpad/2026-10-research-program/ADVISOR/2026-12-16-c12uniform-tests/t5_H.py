"""t5: for cube-degenerate long ends (tau/Q = Z^3 rational, primitive mod g*m), H = denominator of (x - Z)/m."""
import sys
from math import gcd
from fractions import Fraction
from collections import Counter
def icbrt(n):
    s=-1 if n<0 else 1; n=abs(n); r=round(n**(1/3))
    for c in (r-1,r,r+1):
        if c>=0 and c**3==n: return s*c
    return None
for path in sys.argv[1:]:
  Hc=Counter(); ex=Counter()
  for ln in open(path):
    if not ln.startswith('E'): continue
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x)
    g=gcd(x*x,m); X=x**3; M=g*m; best=None
    for Q in range(1,31):
        t=(Q*X)%M; t=t-M if t>M//2 else t
        A=(Q*X-t)//M
        if t==0 or gcd(Q,A)!=1: continue
        if best is None or Q*abs(t)<best[0]*abs(best[1]): best=(Q,t)
    Q,t=best; fr=Fraction(t,Q)
    v=icbrt(fr.numerator); w=icbrt(fr.denominator)
    if v is None or w is None: continue
    Z=Fraction(v,w); H=((x-Z)/m).denominator
    Hc[H]+=1; ex[(H,g,Q,t,str(Z))]+=1
  print(path.split('/')[-1],'H distribution:',sorted(Hc.items())[:30], 'max H',max(Hc))
  print(' top classes:',ex.most_common(15))
