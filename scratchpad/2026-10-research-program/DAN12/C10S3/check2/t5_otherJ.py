# Test 5: the other J' are negligible; |phi1| at (J-J')/(b-1); Dirichlet-kernel bound on Mid_J';
# J* Lipschitz/telescoping bound; the no-J* window claim ||b^i alpha - theta|| >= 1/(3b).
import math, cmath, random
from fractions import Fraction as F
random.seed(5)
def phi1(t,b):
    t=t-math.floor(t)
    s=math.sin(math.pi*t)
    if abs(s)<1e-300: return 1.0+0j
    # exact closed form with phase: (1/b) sum e(-dt) = (1/b) (1-e(-bt))/(1-e(-t))
    return (1-cmath.exp(-2j*math.pi*b*t))/(b*(1-cmath.exp(-2j*math.pi*t)))
def frac(x): return x-math.floor(x)
# (5a) |phi1((J-J')/(b-1))| for all J != J'
for b in (64,256,1024):
    vals=[abs(phi1(j/(b-1),b)) for j in range(1,b-1)]
    print(f"5a b={b}: |phi1(j/(b-1))|, j=1..b-2: min {min(vals):.6e} max {max(vals):.6e}  (1/b = {1/b:.6e})")
# (5b) J* case and non-dyadic J' at b=64
b=64; K1=1; K2=1
for trial in range(4):
    Js=random.randrange(b-1); v=random.randint(1,6); d=random.randrange(2**v)
    r=F(Js,b-1)+F(d,2**v)       # (b-1)r dyadic; denominator (b-1)2^v <= b^2 -> use K1=2
    K1=2
    D=K1+K2+4; Mp=30; w=2*D+Mp
    delta=F(random.randint(-10**6,10**6),10**6)*F(b**K2,b**w)   # |alpha-r|<=b^(K2-w)
    alpha=r+delta
    mid=range(D,w-D)
    worst_J=-1e9; worstJs=0
    for th in [random.random() for _ in range(5)]+[float(F(Js,b-1)), float(F(Js,b-1))+0.5/(b-1)]:
        Mid=1; MidJ=[1]*(b-1); logMidJ=[0.0]*(b-1)
        for i in mid:
            t=float(frac(b**i*alpha))
            Mid*=phi1(t-th,b)
            for J in range(b-1):
                y=float(frac(b**i*alpha - F(J,b-1)))
                f=abs(phi1(y,b))
                logMidJ[J]+=math.log(max(f,1e-300))
                if J==Js: MidJ[J]*=phi1(y,b)
        muJs=phi1(-(th-Js/(b-1)),b)
        diff=abs(Mid-muJs**Mp*MidJ[Js])
        bound=2*math.pi*Mp*b**(K2-D)
        worstJs=max(worstJs,diff/bound)
        for J in range(b-1):
            if J==Js: continue
            worst_J=max(worst_J,(logMidJ[J]-(K1+1-Mp)*math.log(b))/math.log(b))
    print(f"5b b={b} J*={Js} v={v}: max |Mid-mu^M'Mid_J*|/(2pi M' b^(K2-D)) = {worstJs:.3e} (>1 falsifies); "
          f"max over J'!=J* of log_b|Mid_J'| - (K1+1-M') = {worst_J:.2f} (>0 falsifies)")
# (5c) no-J* case: every K1+2 consecutive middle indices contain i with ||b^i alpha - theta|| >= 1/(3b); b=128
b=128; K2=1
bad=0; tot=0; minmax=9
for trial in range(25):
    while True:
        q=random.choice([b+1, (b*b-1)//3, random.randint(3,b*b), 3*b, 5, b*b-1])
        a=random.randrange(1,q)
        if math.gcd(a,q)!=1: continue
        r=F(a,q)
        rd=(r*(b-1)).denominator
        if rd&(rd-1): break       # (b-1)r non-dyadic: no J*
    K1=2; D=K2+4 if K2+4>=K1+K2+2 else K1+K2+2; D=max(D,K1+K2+2); Mp=24; w=2*D+Mp
    alpha=r+F(random.randint(-10**6,10**6),10**6)*F(b**K2,b**w)
    pts=[float(frac(b**i*alpha)) for i in range(D,w-D)]
    thetas=[random.random() for _ in range(40)]+[(2*j+1)/(2*(b-1)) for j in range(b-1)]+pts+[p+1/(3*b) for p in pts]
    for th in thetas:
        dist=[abs(((p-th)+0.5)%1.0-0.5) for p in pts]
        for st in range(0,Mp-(K1+2)+1):
            tot+=1
            m=max(dist[st:st+K1+2])
            minmax=min(minmax,m*3*b)
            if m<1/(3*b): bad+=1
print(f"5c b=128: windows {tot}, windows with no index at distance >= 1/(3b): {bad} (>0 falsifies); min over windows of 3b*max dist = {minmax:.4f}")
