"""Referee A pr98: exact checks of the constants of §§2,4,6 (pi bracketed by Machin partial sums)."""
from fractions import Fraction as F
from math import isqrt, sin, pi
def atan_inv(n,K):
    s=F(0);ps=[]
    for k in range(K):
        s+=F((-1)**k,(2*k+1)*n**(2*k+1));ps.append(s)
    return min(ps[-1],ps[-2]),max(ps[-1],ps[-2])
a5=atan_inv(5,30);a239=atan_inv(239,12)
plo=16*a5[0]-4*a239[1];phi=16*a5[1]-4*a239[0]
assert plo<phi and phi-plo<F(1,10**30)
def sq_hi(x,S=10**30):
    n=x*S*S; r=isqrt(n.numerator//n.denominator)+1; return F(r,S)
def sq_lo(x,S=10**30):
    n=x*S*S; return F(isqrt(n.numerator//n.denominator),S)
M=16*10**6
a=F(1,2)-F(1,M)
C=F(203,1000)
print('1/(pi^2 a) <= C:', 1/(plo**2*a), 1/(plo**2*a)<=C)
T0=F(M,20)-3
print('M/(3 T0) < 6.68:', float(F(M)/(3*T0)), F(M)/(3*T0)<F(668,100))
# p(1): (2/(pi^2 a))^2 <= .165 ; p(2): C^2 <= .042 ; outside: C/(2 i^2)
print('p1', float((2/(plo**2*a))**2), (2/(plo**2*a))**2<=F(165,1000), float(C/2)<=.165)
print('p2', float(C*C), C*C<=F(42,1000), float(C/8)<=.042)
# §6
wp=F(7,100); ap=F(499,1000)
print('3(1/w+1/a)/8 =', float(3*(1/wp+1/ap)/8), '(<6 claimed)')
print('(1/w+1/a)/(4(1-1/pi)) =', float((1/wp+1/ap)/(4*(1-1/plo))), ' < 6:', (1/wp+1/ap)/(4*(1-1/plo))<6)
main=wp*ap/3
atzero=wp*((F(M)/(600*T0))**2+6*F(204,1000)/64)
print('a sinc^2 <= .204/xi^2: 1/(pi^2 a\') =', float(1/(plo**2*ap)), 1/(plo**2*ap)<=F(204,1000))
away=sq_hi(F(M,3))/T0+2*sq_hi(F(18,M))
print('main', float(main), 'atzero', float(atzero), 'away', float(away))
print('margin', float(main-atzero-away), 'lower bound exact > .005:', main-atzero-away>F(5,1000))
for c in [6, (1/wp+1/ap)/(4*(1-1/plo)), 3*(1/wp+1/ap)/8]:
    aw=sq_hi(F(M,3))/T0+2*sq_hi(F(3,M)*c)
    print(' with c=%.4f: away %.7f margin %.7f'%(float(c),float(aw),float(main-atzero-aw)))
# M at which §6 fails (margin 0), with c=6
def marg(Mx):
    T=F(Mx,20)-3
    return wp*ap/3-wp*((F(Mx)/(600*T))**2+6*F(204,1000)/64)-sq_hi(F(Mx,3))/T-2*sq_hi(F(18,Mx))
lo,hi=10**4,M
while hi-lo>1:
    mid=(lo+hi)//2
    if marg(mid)>0: hi=mid
    else: lo=mid
print('§6 margin positive from M =',hi)
# Fejer identity sum_j 1/sin^2(pi(x+j)/D) = D^2/sin^2(pi x)
import random
mx=0
for _ in range(2000):
    D=random.randint(1,340); x=random.random()*0.98+0.01
    s1=sum(1/sin(pi*(x+j)/D)**2 for j in range(D)); s2=D*D/sin(pi*x)**2
    mx=max(mx,abs(s1/s2-1))
print('Fejer identity max rel err', mx)
# sinc max on t>=1
print('max sinc on [1,50]', max(sin(pi*t)/(pi*t) for t in [1+k/10000 for k in range(490000)]))
