# Referee C: sensitivity of the section-5 finite test (float screening only; not a proof).
import sys, math
sys.path.insert(0, sys.argv[1])
exec(open(sys.argv[1] + '/local.py').read().split("pairs = []")[0].split("W = {j")[0])
from exact import f_hi
from fractions import Fraction as Fr
Wf = {j: min(1.0, float(2*f_hi(Fr(j,108)))) for j in range(1,216)}
C = {1: 1.0, 2: 0.708, 4: 0.5}
def run(thr, tmax, usegcd, use3):
    pairs = []
    for q in range(1, 431):
        if use3 and q % 3: continue
        act = active(q)
        gcdqm = 2**min(v(2,q),2) * 3**v(3,q)
        for t in range(1, tmax+1):
            if use3 and v(3,t) != v(3,q): continue
            if usegcd and math.gcd(q,t) != gcdqm: continue
            if sum(Wf[j]*C[r]*min(1.0,(7.18*4*q/(j*t))**2) for j,r in act) >= thr:
                pairs.append((q,t))
    S=set()
    for q,t in pairs:
        g=3**v(3,q)
        if math.gcd(q//g,3)!=1: continue
        inv=pow(q//g,-1,6561)
        for s in (1,-1): S.add((s*(t//g)*inv)%6561)
    roots=[A for A in range(2187) if pow(A,3,6561) in S]
    pr=[(A,c) for A in roots for c in roots if A%3==c%3 and A%9!=c%9]
    p7=[(A,c) for A,c in pr if ((3*c-2*A)*A*A)%6561 in S]
    p1=[(A,c) for A,c in p7 if ((3*A-2*c)*c*c)%6561 in S]
    print(f'thr={thr} tmax={tmax} gcdfilter={usegcd}: pairs {len(pairs)} S {len(S)} roots {len(roots)} pr {len(pr)} p7 {len(p7)} final {len(p1)}', p1[:6])
for args in [(0.445,1200,True,True),(0.445,1200,False,True),(0.40,1200,True,True),(0.35,1200,True,True),(0.30,1200,True,True),(0.25,1200,True,True),(0.445,2400,True,True),(0.40,1200,False,True)]:
    run(*args)
