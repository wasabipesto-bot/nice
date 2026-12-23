# Reference: float value of S(N) = sum_{j=1}^N |sin(pi w j)||sin(pi h j)|/(pi^2 h j^2), and a
# Python simulation of the Nat grid algorithm in src/EvalCore.lean (same integer operations).
import math, sys
from fractions import Fraction as F
PN_LO, PN_HI, PDEN = 314159265358979323846, 314159265358979323847, 10**20
D = 2**64
K = 10
def xlo(m,b): return (PN_LO*m*D)//(PDEN*b)
def xhi(m,b): return -((-(PN_HI*m*D))//(PDEN*b))
def tlo(x,i):
    t=x
    for k in range(i): t = t*x*x//(D*D*(2*k+2)*(2*k+3))
    return t
def thi(x,i):
    t=x
    for k in range(i): t = -((-(t*x*x))//(D*D*(2*k+2)*(2*k+3)))
    return t
def red(a,b):
    m=a%b
    return b-m if 2*m>b else m
def slo(a,b):
    m=red(a,b); l=xlo(m,b); h=xhi(m,b)
    s=sum(tlo(l,i) for i in range(0,K,2))-sum(thi(h,i) for i in range(1,K,2))
    return max(s,0)
def shi(a,b):
    m=red(a,b); l=xlo(m,b); h=xhi(m,b)
    return max(sum(thi(h,i) for i in range(0,K+1,2))-sum(tlo(l,i) for i in range(1,K+1,2)),0)
def termhi(j,wn,wd,hn,hd):
    num=shi(wn*j,wd)*shi(hn*j,hd)*hd*PDEN*PDEN
    den=PN_LO*PN_LO*hn*j*j
    return -((-num)//den)
wn,wd,hn,hd=1,7,3,1024
for N in [64,512,4096,8192]:
    fv=sum(abs(math.sin(math.pi*wn*j/wd))*abs(math.sin(math.pi*hn*j/hd))/(math.pi**2*hn/hd*j*j) for j in range(1,N+1))
    if '--sim' in sys.argv:
        S=sum(termhi(j,wn,wd,hn,hd) for j in range(1,N+1))
        print(N, fv, S/D/D, (S/D/D-fv))
    else: print(N,fv)
# sin check
for (a,b) in [(1,7),(3,1024),(5,11),(1,2),(0,3),(7,7),(-3,8)]:
    print(a,b,slo(a,b)/D, abs(math.sin(math.pi*a/b)), shi(a,b)/D, (shi(a,b)-slo(a,b))/D)
