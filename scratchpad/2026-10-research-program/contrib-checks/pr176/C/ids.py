# Referee C: exact checks of identities (13), (14), the four-corner mixed term, preimages, odd sieve class.
import random, itertools
from fractions import Fraction as Fr
random.seed(176)
subs=[J for k in range(5) for J in itertools.combinations(range(4),k)]
# (13): (n+d*H_J)^3 = n^3 + sum A_i + sum C_ij + d^3 H_J^3
ok13=True
for _ in range(2000):
    n=random.randrange(1,10**12); d=random.randrange(1,99); h=[random.randrange(1,10**4) for _ in range(4)]
    for J in subs:
        H=sum(h[i] for i in J)
        Z=n**3+sum(3*d*n*n*h[i]+3*d*d*n*h[i]**2 for i in J)+sum(6*d*d*n*h[i]*h[j] for i,j in itertools.combinations(J,2))
        ok13&=((n+d*H)**3==Z+d**3*H**3)
# (14): alternating sum of B_J^2 over 11 symbolic inputs
ok14=True
for _ in range(2000):
    x=random.randrange(50); a=[random.randrange(50) for _ in range(4)]; c={p:random.randrange(50) for p in itertools.combinations(range(4),2)}
    s=0
    for J in subs:
        B=x+sum(a[i] for i in J)+sum(c[p] for p in itertools.combinations(J,2))
        s+=(-1)**len(J)*B*B
    ok14&=(s==2*(c[(0,1)]*c[(2,3)]+c[(0,2)]*c[(1,3)]+c[(0,3)]*c[(1,2)]))
# linear analogue: alternating sum of B_J is 0 (test 1(b))
okLin=all(sum((-1)**len(J)*(5+sum(J)) for J in subs)==0 for _ in [0])
# four-corner: m*t alternating sum = (U-U')(Y-Y')/D^2 + integer
ok4=True
for _ in range(2000):
    b=random.choice([6,7,10,12,13]); l=2; i0=random.randrange(0,3); D=b**l
    tf=Fr(random.randrange(b**8),b**8)/b**(i0+2*l); mf=random.randrange(b**(i0))+b**(i0+2*l)*random.randrange(50)
    U=lambda X:(X*7+3)%D; V=lambda Y:(Y*5+1)%D
    def ph(X,Y):
        t=tf+Fr(X,b**i0*D)+Fr(Y,b**i0*D*D); m=mf+b**i0*U(X)+b**i0*D*V(Y); return m*t
    X,X2,Y,Y2=[random.randrange(D) for _ in range(4)]
    alt=ph(X,Y)-ph(X2,Y)-ph(X,Y2)+ph(X2,Y2)-Fr((U(X)-U(X2))*(Y-Y2),D*D)
    ok4&=(alt.denominator==1)
# preimages of w -> 2c(w+delta) mod b for units c
pre=max(sum(1 for w in range(b) if (2*c*(w+dl))%b==v) for b in range(3,60) for c in range(1,b) if __import__('math').gcd(c,b)==1 for dl in (0,1) for v in range(b))
# odd admissible b: n = d/2-1 satisfies n^2(n+1) = b(b-1)/2 mod d
okS=all(((d//2-1)**2*(d//2))%d==(b*d//2)%d for b in range(5,400,2) if b%4==1 for d in [b-1])
print(ok13,ok14,okLin,ok4,pre,okS)
