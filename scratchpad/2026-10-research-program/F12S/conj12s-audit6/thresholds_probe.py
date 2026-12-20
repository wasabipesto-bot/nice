"""Auditor's recomputation (C43 audit), exact integers.
(1) Blueprint §2.0 list: per class the engine thresholds of Step 1/2(a) in the heavy family, against XII16's
    Proposition L' bound H** = max(ceil(N_min/g) - 1, floor(11 c1 + 0.6)), and the bounds `hb` the class lemmas pass
    to `steps12` (checking `steps12`'s side condition hbnd exactly as stated in Lean).
(2) The XII16 constants H* and H** from their definitions.
(3) The tight numeric lines of the Lean proof at their corners.
(4) A Python twin of ProbeC43's engine guards (scaled_q / zero_half_q at small instances) and a control with
    random X at the same m and positions, to measure how discriminating the guards are.
Usage: python3 -I thresholds_probe.py"""
from fractions import Fraction as F
import math, random

classes = [(3,1,9),(4,1,8),(4,1,16),(4,2,16),(7,1,49),(8,1,64),(9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)]
hb_passed = {(3,1,9):449,(4,1,8):241,(4,1,16):721,(4,2,16):2177,(7,1,49):1921,(8,1,64):None,
             (9,1,27):2688,(9,3,27):2688,(9,1,54):10560,(9,2,27):2688,(9,2,54):10560}
table_bound = {(4,2,16):2177,(9,2,27):2688,(9,1,27):2688,(9,3,27):2688,(9,1,54):10560,(9,2,54):10560}
print('(1)+(2) per class: u, engine c=4u+1, engine threshold T_e = max(2(4u+3)^2-1, ceil(135(4u+1)Q/(2g))),')
print('        XII16 r0, N_min, H*, H** (Prop L′), ratio H**/(T_e+1), hb passed, hbnd holds for hb')
for (g,Q,T) in classes:
    u = T//g; assert u*g == T
    c = 4*u+1
    t1 = 2*(4*u+3)**2 - 1
    t2 = -(-135*c*Q // (2*g))            # least hb with 135 c Q <= 2 g hb
    Te = max(t1, t2)
    design = max(2*(4*u+3)**2 - 1, F(3000*c*Q, 1) / (g*F(4445,100)))
    r0 = 4*T+1; Nmin = 2*(4*T+2)**2
    c1 = F(6*r0*Q, g)
    Hs = 660*F(r0*Q, g) + 60
    Hss = max(-(-Nmin//g) - 1, math.floor(11*c1 + F(6,10)))
    hb = hb_passed[(g,Q,T)]
    ok = None if hb is None else (2*(4*u+3)**2 <= hb+1 and 135*c*Q <= 2*g*hb)
    print(f'  {(g,Q,T)}: u={u} c={c} T_e={Te} (design form {float(design):.1f}) r0={r0} N_min={Nmin} '
          f'H*={float(Hs):.1f} H**={Hss} ratio={Hss/(Te+1):.2f} hb={hb} hbnd={ok}'
          + (f' table bound {table_bound[(g,Q,T)]}' if (g,Q,T) in table_bound else ''))

print('\n(3) tight lines of the proof (Lean inequalities, at their corners)')
# s1_core heavy: 500(H + 6 c Q k) < 49 g k H with 135 c Q <= 2 g hb, H >= hb+1, g k >= 110
worst = None
for (g,Q,T) in classes:
    u = T//g; c = 4*u+1; hb = hb_passed[(g,Q,T)] or (2*(4*u+3)**2-1)
    for gk in [110, 111, 220, 10**4]:
        if gk % g: continue
        k = gk//g; H = hb+1
        lhs = 500*(H + 6*c*Q*k); rhs = 49*g*k*H
        m = lhs/rhs
        worst = max(worst or 0, m)
        if gk <= 111 or m > 0.99: print(f'  s1 heavy {(g,Q,T)} gk={gk} H={H}: 500(H+6cQk)={lhs} < 49gkH={rhs}: {lhs<rhs} ({m:.4f})')
    # generic bound from hbnd: 3000 c Q k <= 3000*2 g hb k/135 < 44.45 g k H
print('  worst ratio over listed corners:', round(worst,4))
# the abstract worst case allowed by hbnd only (135 c Q = 2 g hb exactly, H = hb+1, S = 110)
for hb in [241, 449, 2177]:
    g=1; S=110; H=hb+1; cQk6 = F(6*2*g*hb, 135)*S/g
    lhs = 500*(H + cQk6); rhs = 49*S*H
    print(f'  hbnd-extreme hb={hb}: 500(H+6cQk)={float(lhs):.1f} vs 49SH={rhs}: {lhs<rhs}')
# s1 Step 2(b): sigma >= 12, N0 >= 4000, X <= 9 sigma
print('  s1_arith corner sigma=12 N=4000 X=108:', 500*(4000+6*108), '<', 49*12*4000, 500*(4000+6*108) < 49*12*4000)
print('  s1_arith2 corner sigma=11 H=10^6 X=981:', 500*(10**6+6*981), '<', 49*11*10**6)
print('  middle band: H >= ceil(1.02e10/109) =', -(-10200000000//109))

print('\n(4) ProbeC43 twin: scaled_q / zero_half_q conclusions at small instances, and a random-X control')
def digit(m, X, k):
    raw = (m+1)*X*(m*m*k*(k-1) + 2*m*k + 2)
    return (raw // (2*m**3)) % (m+1)
def left(s,q,D,j): return (s - j*q*D)//2
def right(s,q,D,j): return (s + j*q*D)//2
def drift(m,D,t): return (m+1)*(2*m*D*t)
def guard_scaled(X_of, rng=None):
    res=[]
    for t in [1,-1,2,-2]:
        for s in [-1,1,3,9,51]:
            for v in [-2,0,4]:
                g,q,D,H,c = 3,3,5,101,5
                m=g*D*H; B=g*((H*v - t*(s-1))//2)
                assert (m*B+g*t) % q == 0
                X = X_of(m,B,g,t,q)
                ok = any(digit(m,X,left(s,q,D,r))==digit(m,X,right(s,q,D,r)) or
                         digit(m,X,left(s,q,D,3*r))==digit(m,X,right(s,q,D,3*r)) for r in [1,3,5])
                res.append(ok)
    return res
def guard_zero(X_of):
    res=[]
    for t in [3,-3]:
        for s in [-1,1,3,9]:
            for v in [-2,0,4]:
                g,q,D,H = 3,3,101,101
                m=g*D*H; B=g*((H*v - t*(s-1))//2)
                assert (m*B+g*t) % q == 0 and 2*abs(drift(m,D,g*t)) < 2*m**3
                X = X_of(m,B,g,t,q)
                res.append(digit(m,X,left(s,q,D,1))==digit(m,X,right(s,q,D,1)) or
                           digit(m,X,right(s,q,D,1))==digit(m,X,right(s,q,D,3)))
    return res
true_X = lambda m,B,g,t,q: (m*B+g*t)//q
rs = guard_scaled(true_X); rz = guard_zero(true_X)
print(f'  scaled_q guard, true X: {sum(rs)}/{len(rs)} instances with an equal pair')
print(f'  zero_half_q guard, true X: {sum(rz)}/{len(rz)}')
random.seed(20261220)
for trial in range(3):
    rnd = lambda m,B,g,t,q: random.randrange(1, m**3)
    cs = guard_scaled(rnd); cz = guard_zero(rnd)
    print(f'  control (random X), trial {trial}: scaled {sum(cs)}/{len(cs)}, zero {sum(cz)}/{len(cz)}')
