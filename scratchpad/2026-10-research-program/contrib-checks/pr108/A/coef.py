# §2.1: numeric (double precision) check of |c(u)| formulas and of the two closed-form sums and their bounds
import math, cmath
def c_num(f,u,n=4000):
    h=1.0/n; s=0
    for k in range(n):
        t=(k+.5)*h; s+=f(t)*cmath.exp(-2j*math.pi*u*t)
    return abs(s*h)
f1=lambda t: math.sin(math.pi*t)**2; f2=lambda t: math.sin(math.pi*t)
def c1(u): return abs(math.sin(math.pi*u))/(2*math.pi*abs(u*(1-u*u))) if abs(u*(1-u*u))>1e-12 else None
def c2(u): return 2*abs(math.cos(math.pi*u))/(math.pi*abs(1-4*u*u)) if abs(1-4*u*u)>1e-12 else None
worst=0
for u in [0.13,0.37,0.77,1.3,2.6,-3.4,5.5,-0.41,7.25]:
    for f,c in ((f1,c1),(f2,c2)):
        worst=max(worst,abs(c_num(f,u)-c(u)))
print("max |quadrature - formula| over test u:",worst)
mx1=mx2=0; mxd1=mxd2=0
for k in range(1,500):
    t=k/1000
    S1=sum(c1(i-t) for i in range(-20000,20001)); S2=sum(c2(i-t) for i in range(-20000,20001))
    C1=math.sin(math.pi*t)*(4-t+t*t)/(2*math.pi*t*(1-t*t)*(2-t)); C2=4*math.cos(math.pi*t)/(math.pi*(1-4*t*t))
    mxd1=max(mxd1,abs(S1-C1)); mxd2=max(mxd2,abs(S2-C2)); mx1=max(mx1,C1); mx2=max(mx2,C2)
print("closed form vs truncated sum max diff:",mxd1,mxd2," (truncation tail ~1e-9 / 1e-5)")
print("max closed forms on (0,1/2):",mx1,"<= 1.16?",mx1<=1.16," ",mx2,"<= 4/pi?",mx2<=4/math.pi+1e-12)
