# Test 8: parameter arithmetic (A = 1, 2, and others) at k = 15599 and larger; final constants; (ii), (iii) constants.
import math
from fractions import Fraction as F
L2=math.log(2)
def Phi(k): return k*L2-1164*math.log(k*L2+4)
print(f"Phi(15598)={Phi(15598):.6f}  Phi(15599)={Phi(15599):.6f}  Phi(1674)={Phi(1674):.2f}  (need Phi(15598)<0<=Phi(15599))")
print("first k>=1197 with Phi>=0:", next(k for k in range(1197,40000) if Phi(k)>=0))
print("13.62 const:", 4*2**(1/3)/(1-2**(-2/3)), " 17*ln(1/0.96)=", 17*math.log(1/0.96), ">= ln2", 17*math.log(1/0.96)>=L2)
rho=0.96
ok_all=True
for A in (1,1.3,2,3.7,5,10,47.2,100):
    a=math.ceil(A); m0=math.ceil(1.8*A)+4; K1=78*m0+1; K2=232*m0+1; D=311*m0+3*a+5; c1=17*(m0/3+1.2*A+2)
    assert D==K1+K2+3*a+m0+3
    c3=(K1+2)*(c1+1)+2*D
    for k in (15599,15600,40000,10**6):
        lb=k  # log2 b
        G=k*L2+4; lgG=math.log2(G)
        Wlow=2*D+(K1+2)*math.ceil(c1*k)
        conds={}
        conds['K']= lgG <= lb/1164
        conds['Q']= 240 <= lb and 714<=lb
        p0=math.ceil(481/k+156*m0); s0=math.ceil(716/k+232*m0)
        conds['p0s0']= p0==156*m0+1 and s0==232*m0+1 and p0<=D and s0<=D and p0+s0<=2*D<=Wlow
        conds['D']= D>=K1+K2+2 and D>=K2+4 and D>=K1+1
        # pT+sT <= 3+388 log_b T : constant part (481+716)/k + 2 <= 3
        conds['pTsT']= (481+716)/k+2<=3
        target=-(1.2*A+1.5)*lb
        Esm=math.log2(13.62)+lb+3*lgG-(2*m0/3)*lb
        conds['Esmall']= Esm<=target
        t=-(m0/3+1.2*A+2)*lb
        for w in (Wlow, None):  # None = b^A (largest w): only affects (i)
            lw = math.log2(Wlow) if w is not None else A*lb
            Mp = (Wlow-2*D) if w is not None else None
            ti=math.log2(2*math.pi)+lw+(K2-D)*lb
            conds['i'+('lo' if w else 'hi')]= ti<=t
        Mp=Wlow-2*D; Nrho=Mp//(K1+2)
        tii=Nrho*math.log2(rho)
        conds['ii']= Nrho>=math.ceil(c1*k) and tii<=t
        tiii=(K1+2-Mp)*lb
        conds['iii']= tiii<=t
        Ebig=2+(388*m0+2)*lgG+math.log2(3)+t
        conds['Ebig']= Ebig<=target
        conds['Esum']= max(Esm,Ebig)<=target   # each <= b^{-1.2A-3/2}, so the sum <= 2 b^{-1.2A-3/2}
        conds['N>=64']= Mp>=64
        bad=[c for c,v in conds.items() if not v]
        if bad: ok_all=False
        if k==15599 or bad:
            print(f"A={A} k={k}: m0={m0} K1={K1} K2={K2} D={D} c1={c1:.4f} c3={c3:.4f} W_low={Wlow:.6e} N_rho={Nrho}; "
                  f"margins (log2, in units of k): Esmall {(Esm-target)/k:.4f}, Ebig {(Ebig-target)/k:.4f}, ii {(tii-t)/k:.4f}; failing: {bad}")
print("all parameter conditions hold:", ok_all)
# (tau) of C10S at b=128
b=128; print("(tau) at b=128:", 0.84/b-b**-5-1/(2*(b-1)) >= 1/(3*b), " at b=64:", 0.84/64-64**-5-1/(2*63)>=1/(3*64))
# Lemma 4.6: 8 M_w^3 >= b^w exactly
def icbrt_ceil(X):
    lo,hi=0,1
    while hi**3<X: hi*=2
    while lo<hi:
        m=(lo+hi)//2
        if m**3>=X: hi=m
        else: lo=m+1
    return lo
bad46=[(b,w) for b in (64,128,256,1024,2**16) for w in range(1,61) if 8*(icbrt_ceil(b**w)-icbrt_ceil(b**(w-1)))**3 < b**w]
print("Lemma 4.6 8M^3>=b^w failures:", bad46)
# Lemma U*: epsU*(N) <= 0.21/N for N >= 64
def epsU(N): return 0.2001/N + (1+0.7237*math.sqrt(N))*math.exp(-0.4111*N) + 0.7237*math.sqrt(N)*2**(1-N)/(N-1)
print("max N*epsU*(N) over N in [64,10^5]:", max(N*epsU(N) for N in range(64,100001)), " sqrt(pi/6)=",math.sqrt(math.pi/6))
# (ii): exact epsilon(b,w,s) at extreme points vs 25 lam + 0.43 w^{-1/3}; b -> infinity limit (b/(b+1) = 1) and b = 2^20
def eps_exact(bb,w,D,y0):
    N=w-2*D; X=D*(bb-1); s2=N*(bb*bb-1)/12
    u=y0*y0/(2*s2); nup=abs(y0)*X/s2; num_=(2*abs(y0)*X+X*X)/(2*s2); e=epsU(N)
    den=math.exp(-num_)-e*math.exp(u)
    if den<=0: return float('inf')
    return (math.exp(nup)-math.exp(-num_)+2*e*math.exp(u))/den
worst=0; arg=None
for A in (1,2,5):
    m0=math.ceil(1.8*A)+4; D=311*m0+3*math.ceil(A)+5
    for lw in [math.log10(1e6*D*D)+x for x in (0,0.01,0.5,1,2,3,5,8,12)]:
        w=int(10**lw)
        Cmax=0.33*math.sqrt(math.log(w))
        for C in (0,0.5,1,2,Cmax):
            if C>Cmax: continue
            lam=(C+1)*D/math.sqrt(w)
            if lam>1e-3: continue
            for bb in (2.0**20,2.0**40):
                y0=C*bb*math.sqrt(w)
                r=eps_exact(bb,w,D,y0)/(25*lam+0.43*w**(-1/3))
                if r>worst: worst=r; arg=(A,w,C,bb)
print(f"(ii): max eps(b,w,s)/(25 lam + 0.43 w^-1/3) = {worst:.4f} at (A,w,C,b)={arg} (>1 falsifies)")
print("(ii) check w^-0.3466 at w=1e6*1874^2:", (1e6*1874**2)**-0.3466, " 24.153/0.98789=",24.153/0.98789, " 0.4201/0.98789=",0.4201/0.98789)
print("(iii) consts: 0.999*0.99/0.7237=",0.999*0.99/0.7237, " 2/1.36=",2/1.36, " w0 for 0.21/w<=0.01 w^-0.6534001:", math.ceil(21**(1/0.3465999)))
A=1; m0=6; K1=469; c1=17*(2+1.2+2); print("c3(1) exact =", (K1+2)*(c1+1)+2*1874, "; c3(1)*k0^2 =", ((K1+2)*(c1+1)+2*1874)*15599**2)
