# wchain.py (tl2q-bp, leg 2): one-sided chain of the parity-WEIGHT scheme (section 8.4).
# tau grows as y decreases: dtau/d(-y) = 2 ln2 K/(a - tau*y*(1-y)), a = a(y,tau) = largest a with
# phi(y,a)*exp(2 tau*INF) <= PHI (INF = 1: the inflation of Lemma C^w; INF = 0: no inflation, hypothetical),
# K = 1 + 2 log2(1/(1-y)). The chain ends (success) when 2y <= a(y,tau) (every node parity-usable, no bad term);
# it fails when a(y,tau) - tau*y*(1-y) <= 0 or no a exists. Prints the largest y1 that succeeds.
import sys, math
PHI=0.49
def phi(y,a): return (1-y+a/2)*(y+a/2)/(1-y-a/2)**2
def aof(y,tau,inf):
    c=PHI*math.exp(-2*tau*inf)
    if phi(y,0)>=c: return None
    lo,hi=0.0,2.0
    for _ in range(60):
        m=(lo+hi)/2
        if 1-y-m/2>0 and phi(y,m)<=c: lo=m
        else: hi=m
    return lo
def chain(y1,inf,h=1e-5):
    y,tau=y1,0.0
    while True:
        a=aof(y,tau,inf)
        if a is None: return False,y,tau
        if 2*y<=a: return True,y,tau
        den=a-tau*y*(1-y)
        if den<=0: return False,y,tau
        K=1+2*math.log2(1/(1-y))
        tau+=2*math.log(2)*K/den*h; y-=h
for inf in (1,0):
    best=None
    for i in range(1,400):
        y1=i/1000
        ok,y,t=chain(y1,inf)
        if ok: best=(y1,y,t)
        else: print("inflation",inf,"first failure at y1 =",y1,"(stuck at y=%.4f tau=%.3f)"%(y,t)); break
    print("inflation",inf,"largest y1 that succeeds:",best)
