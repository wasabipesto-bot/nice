from fractions import Fraction as F
from math import ceil
def ff(x,k):
    r=1
    for i in range(k): r*=x-i
    return r
for k in (10,20,40,60):
    b=2**k; L=(b+3)//5; m=b//2; ne=b-L
    f2=F(ff(ne,4),ff(b,4)); f1=2*(F(ff(ne,2),ff(b,2))-f2); f0=1-f1-f2
    k0=F(L*L,m*(m-1)); k1=F(4*ff(ne,2)*L,ff(b,3)); k2=f2
    print(k, "f0,f1,f2=%.6f %.6f %.6f"%(f0,f1,f2), "k0,k1,k2=%.6f %.6f %.6f"%(k0,k1,k2), "k1+k2=%.6f"%(k1+k2), "C_X bound=%.6f"%((4-k0)/(k1+k2)))
print("limits: 4/25=",F(4,25)," 256/625+64/125=",F(256,625)+F(64,125)," (4-4/25)/(576/625)=",(4-F(4,25))/F(576,625))
print("0.8^4=",F(4,5)**4," 2*(0.64-0.4096)=",2*(F(16,25)-F(4,5)**4)," f0 lim=",1-2*(F(16,25)-F(4,5)**4)-F(4,5)**4)
