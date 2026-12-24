# range.py (tl2q-bp, leg 3), light version (well under a second): the largest y1 of Theorem P.
# R(y,a) = max_{0<lam<=4} [lam*a/2 + kap(lam)*(y^2+a^2/4)/4 - y ln cosh lam] - 2h(y), kap = 2/(1+e^{2lam}) (kap = 0:
# without the distinctness factor). R decreases in y and increases in a (section 9), so the condition is
# R(y1, a) > 0 with a just below amax(y1), the largest a with phi(y1,a) < 1/2.
import math
def h(x): return (1-x)*math.log(1-x)+x
def phi(y,a): return (1-y+a/2)*(y+a/2)/(1-y-a/2)**2
def R(y,a,dist):
    if a>=2*y: return float('inf'),None
    best=(-1e9,None)
    for i in range(1,4001):
        lam=i*0.001; k=2/(1+math.exp(2*lam)) if dist else 0.0
        v=lam*a/2+k*(y*y+a*a/4)/4-y*math.log(math.cosh(lam))
        if v>best[0]: best=(v,lam)
    return best[0]-2*h(y),best[1]
def amax(y1):
    lo,hi=0.0,1.0
    for _ in range(60):
        m=(lo+hi)/2
        if phi(y1,m)<0.5: lo=m
        else: hi=m
    return lo
for dist in (False,True):
    lo,hi=0.13,0.3333
    for _ in range(30):
        m=(lo+hi)/2
        if R(m,amax(m),dist)[0]>0: lo=m
        else: hi=m
    print(("with" if dist else "without"),"distinctness: y1* =",round(lo,5),"amax(y1*) =",round(amax(lo),5))
for y1 in (0.16,0.165,0.17,0.175,0.18):
    a=amax(y1)
    for dist in (False,True):
        r,lam=R(y1,a,dist)
        print(f"y1={y1} a={a:.4f} phi={phi(y1,a):.4f} dist={dist} R={r:.5f} lam*={lam}")
# the theorem's choice
y1=0.17; a=0.21
for dist in (False,True):
    r,lam=R(y1,a,dist); print(f"CHOICE y1={y1} a={a} phi={phi(y1,a):.5f} log2(1/phi)-1={math.log2(1/phi(y1,a))-1:.5f} dist={dist} R(y1,a)={r:.6f} at lam={lam}")
