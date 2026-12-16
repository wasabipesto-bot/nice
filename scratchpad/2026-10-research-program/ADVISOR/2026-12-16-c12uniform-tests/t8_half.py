"""t8: turn-3 Lemma 6 (half-integral reflection). (i) data: max end - m/8 over long ends with g=4, X = +-8 mod 4m.
(ii) mechanism: m = 4P (P odd, any), digits with x^3 = 4mA + 8e; for S with e(S-1)+A = 0 mod P, the pairs
k+- = (S+-D)/2, D in {1,7} (S odd) or {2,8} (S even): one pair has equal cube digits D(k)."""
import random
from math import gcd, floor
from fractions import Fraction as Fr
F='/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII11/data/elines_1001_1e6.txt'
mx=-10**9; arg=None; n=0
for ln in open(F):
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x);E=int(e)
    if m%4 or gcd(x*x,m)!=4: continue
    t=x**3 % (4*m)
    if t in (8,4*m-8):
        n+=1
        if E-m/8>mx: mx=E-m/8; arg=(m,x,s,E)
print('(i) lines',n,'max end - m/8 = %.2f'%mx, arg)
def Dk(X,m,k):
    Fk=X*(k*(k-1)//2)+Fr(X*k,m)+Fr(X,m*m); z=Fk/m-floor(Fk/m); return floor((m+1)*z)
random.seed(5); tests=0; fails=0; firstonly=0
for _ in range(400):
    P=random.randrange(1001,200001,2); m=4*P
    # digits x with x^3 = +-8 mod 4m: x = 2y, y^3 = +-1 mod m/2? search a few random roots
    cands=[x for x in (m-2,2) ]
    for _r in range(2000):
        x=random.randrange(2,m,2)
        if (x**3 - 8)%(4*m)==0 or (x**3+8)%(4*m)==0: cands.append(x)
    for x in set(cands):
        X=x**3; r=X%(4*m); e=1 if r==8 else -1; A=(X-8*e)//(4*m)
        # S with e(S-1)+A = 0 mod P
        S0=(1 - e*A)%P
        for S in (S0+P*random.randint(-20,20), S0+P*random.randint(-20,20)+P):
            Ds=(1,7) if S%2 else (2,8)
            ok=[Dk(X,m,(S+D)//2)==Dk(X,m,(S-D)//2) for D in Ds]
            tests+=1
            if not any(ok): fails+=1
            elif ok[0] and not ok[1]: firstonly+=1
print('(ii) centre tests',tests,'neither pair collides',fails,'first only',firstonly)
