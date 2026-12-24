# budget.py (tl2q-jc): continuum rates of section 4 (judgement-level accounting, not proofs).
# (W) worst-case bit split and crude overlap: sup_l [l*a/2 - int_0^y ln(p e^l + (1-p) e^-l) ds] - h(y), p(s) = 1/(2(1-s));
# (F) fair forced parities, crude overlap, joint statistic: sup_l [l*a - 2 y ln cosh l] - h(y);
# (P3) BP's Proposition P3 for comparison: sup_l [l*a/2 - y ln cosh l] - 2h(y).
# a = amax(y1) (phi(y1,a) < 1/2). Prints the largest y1 with a positive rate for each.
import math, time
t0=time.time()
def h(x): return (1-x)*math.log(1-x)+x
def phi(y,a): return (1-y+a/2)*(y+a/2)/(1-y-a/2)**2
def amax(y):
    lo,hi=0.0,1.0
    for _ in range(50):
        m=(lo+hi)/2
        if phi(y,m)<0.5: lo=m
        else: hi=m
    return lo*0.9999
def rW(y,a):
    best=-9
    for i in range(1,1501):
        l=i*0.002; integ=0; n=200
        for k in range(n):
            s=(k+0.5)*y/n; p=1/(2*(1-s)); integ+=math.log(p*math.exp(l)+(1-p)*math.exp(-l))*y/n
        best=max(best,l*a/2-integ)
    return best-h(y)
def rF(y,a): return max(i*0.001*a-2*y*math.log(math.cosh(i*0.001)) for i in range(1,3001))-h(y)
def rP3(y,a): return max(i*0.001*a/2-y*math.log(math.cosh(i*0.001)) for i in range(1,3001))-2*h(y)
for name,f in (("P3",rP3),("F",rF),("W",rW)):
    lo,hi=0.13,0.333
    for _ in range(22):
        m=(lo+hi)/2
        if f(m,amax(m))>0: lo=m
        else: hi=m
    print(name,"largest y1 =",round(lo,4),"a =",round(amax(lo),4))
for y in (0.17,0.18,0.19,0.2,0.21,0.22,0.25,0.3):
    a=amax(y); print(f"y={y} a={a:.4f} P3={rP3(y,a):+.5f} F={rF(y,a):+.5f} W={rW(y,a):+.5f}")
print(f"elapsed {time.time()-t0:.1f} s")
