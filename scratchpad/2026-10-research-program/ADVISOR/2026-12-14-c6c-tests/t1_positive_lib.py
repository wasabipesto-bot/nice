# Test of the advisor's turn-1 positive claim: placement (8),(12)-(14),(18); predicted limits
# D/b 0.752889, square 0.4, cube 0.574875, |S&C|/b 0.221986, cov(S,C) -0.007964.
# Formulas copied from the answer; scoring by exact big integers (c6lib).
import sys, time, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6lib import digits, nlen
def iroot5(x):
    lo,hi=0,1
    while hi**5<=x: hi*=2
    while hi-lo>1:
        m=(lo+hi)//2
        if m**5<=x: lo=m
        else: hi=m
    return lo
def make_root(k,dh=4,dd=4,Uchoice=None):
    b=1<<k; p=b-1; L=(b+3)//5; E=L-3
    h=(7*p+29)//30+dh; d=p//10-dd
    i2,i3,i4,i8,i9=(pow(x,-1,p) for x in (2,3,4,8,9))
    A=(-3*h*h*i2+3*h*i2-i8)%p
    B=(-3*d*d*i2-3*d*i2-i8)%p
    C=(6*h*d+3*h*E+E*(E-1)//2+(E-3*h+3*d+1)**2*i4)%p
    J=((C+B-2*A-2)*i9)%p
    T=((B-A-1)*i3-J)%p
    if Uchoice is None:
        U=iroot5(b) if k%4==1 else iroot5(b*b)
    else: U=Uchoice
    H=h+p*J+p*p*U; t=d+p*T
    bE=1<<(k*E); n=H*bE+(bE-1)//p+t
    return n
