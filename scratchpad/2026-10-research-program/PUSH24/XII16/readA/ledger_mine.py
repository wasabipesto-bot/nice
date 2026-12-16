from fractions import Fraction as F
from math import ceil, floor
C=[(2,1,8),(2,4,4),(3,1,9),(4,1,8),(4,1,16),(4,2,16),(5,1,25),(6,1,36),(7,1,49),(8,1,64),(9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)]
Hs={}
for g,Q,t in C:
    r0=4*t+1; Nmin=2*(4*t+2)**2; c1=F(6*r0*Q,g); Hst=660*F(r0*Q,g)+60; Hs[(g,Q,t)]=Hst
    Hss=max(ceil(F(Nmin,g))-1, floor(11*c1+F(6,10)))
    print((g,Q,t),'Nmin',Nmin,'H*',float(Hst),'gH*>=Nmin',g*Hst>=Nmin,'H**',Hss,'terms',ceil(F(Nmin,g))-1,floor(11*c1+F(6,10)))
mx=max(Hs.values()); print('10 H*^2', float(10*mx*mx))
def least(f):  # least integer m with f(m) true, monotone
    lo,hi=1,10**12
    while lo<hi:
        mid=(lo+hi)//2
        if f(mid): hi=mid
        else: lo=mid+1
    return lo
print('step4', least(lambda m:F(m,16)+18<F(m,10)), least(lambda m:F(m,14)+18<F(m,10)), least(lambda m:F(m,18)+24<F(m,10)))
print('(3;1;9)', least(lambda m:F(m,15)+57*Hs[(3,1,9)]+6<F(m,10)))
print('(7;1;49)', least(lambda m:F(m,21)+297*Hs[(7,1,49)]+6<F(m,10)))
print('(9;.;27) f=2', least(lambda m:F(m,45)+495*Hs[(9,3,27)]+6<F(m,10)))
print('(4;1;8)', least(lambda m:F(m,24)+51*Hs[(4,1,8)]+6<F(m,10)))
print('(5;1;25)', least(lambda m:F(m,15)+153*Hs[(5,1,25)]+6<F(m,10)))
print('(6;1;36)', least(lambda m:F(m,12)+24<F(m,10)))
import math
print('(2;1;8)', least(lambda m: m/12+198*math.sqrt(m/2)+6 < m/10))
# f>=3, (9;1;27)/(9;3;27): W + 165 Q 3^(f-2) + 6 < W 3^f/10 for W>=2689, f=3..40, Q=3
ok=all(F(W)+165*3*3**(f-2)+6 < F(W*3**f,10) for f in range(3,41) for W in (2689,2690,10**6))
print('f>=3 27-classes ok', ok, 'least W at f=3', least(lambda W: F(W)+165*3*3+6 < F(W*27,10)))
# 54-classes, 4|m: W/4 + 6*217*Q*3^(f-2)+6 and W/2+327*3^(f-2)+6 < W 3^f/10, W>=10561
ok=all(F(W,4)+6*217*2*3**(f-2)+6 < F(W*3**f,10) and F(W,2)+327*3**(f-2)+6 < F(W*3**f,10) for f in range(2,41) for W in (10561,10564,10**7))
print('54-classes ok', ok, 'least W f=2 (Q=2)', least(lambda W: F(W,4)+2604+6 < F(9*W,10)), 'typeH', least(lambda W: F(W,2)+327+6<F(9*W,10)))
