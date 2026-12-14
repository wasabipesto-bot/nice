from math import sin, pi, sqrt
import sys, os; sys.dont_write_bytecode=True; sys.path.insert(0, os.getcwd()); import mkdig
def F(t): t=abs(t); return (2-t+sin(pi*t)/pi)/4 if t<=2 else 0
def s2(u): return (sin(pi*u)/(pi*u))**2
M=2000000; m=3*M; b=m+1; th=0.07
E=8*sqrt(m/3)*(m+1)/((th*m-4)*((m+1)/5-th*m-4)); cG=3*m/(th*m-5)
print('E %.5f cG %.5f generic Phi %.5f'%(E,cG,(2.5+12/b)*(cG/360)**2+E+3*pi**2/(4*b**3)))
for t in range(1,7):
    res=0
    for j in range(1,6):
        lo=j*t*(1.05-60/m); hi=j*t*(1.5+7.5/m); n=20000
        mx=max(s2(lo+(hi-lo)*i/n) for i in range(n+1))+pi*(hi-lo)/n
        z=10*j*t/M; kap=(pi*z/sin(pi*z))**2
        res+=2*F(j*M/b)*min(1,mx*kap)
    print('family |t|=%d resonant <= %.5f Phi <= %.5f'%(t,res,res+E+3*pi**2/(4*b**3)))
# integrality: least d_j(X7) over generic ordered pairs of S at some primes
for M in mkdig.primes_sample(6, 2000000, 60000000, 3):
    m=3*M; S=[]
    for t in range(1,7):
        for sg in (1,-1): S+=mkdig.class3_digits(M,1,sg*t)
    least=None
    for a in S:
        for c in S:
            if a==c or a+c==m: continue
            X=3*a*a*c-2*a**3
            for j in range(1,6):
                d=(j*X)%(9*M); d=min(d,9*M-d)
                least=d if least is None else min(least,d)
    print(M,len(S),'least d_j(X7)',least)
