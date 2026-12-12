"""T3 (round-2 Sections 4-5, R1 in the core case M = 2P): words (m-2, x) [m-2 high] and (x, m-2) [m-2 low], x the two
admissible omega-digits, u sampled with min(u, v) >= 0.293 M.  Square segments restricted to I = (0.002M, 0.290M) as in t2;
the m-2 cube end restricted to k/M in (0.15, 0.29) (high: digit j = k + 1 of (a/m)^3; low: b-adic digit s - 1... position -s).
Reports per word: square-only cross collisions; collisions of the three nonresonant square parts with the m-2 cube box;
the three nonresonant intercepts (table: bottom -C*, next-bottom C*-B*, next-top B*-A*, top A*, with A* = a^2/m,
B* = 2ac/m, C* = c^2/m, mod 4); claim (7): with no square collision the sorted intercepts satisfy 1.21<x<1.96, 2.48<y<3.03."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from core import core_bases, admissible
from t2_omega import segs
from lib import high_cu, low_cu
lo, hi, nu = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
stats = dict(words=0, sq_free=0, final_free=0, seven_viol=0, cube_hits_min=None)
for b in core_bases(lo, hi):
    m = b-1; M = m//4; L = -(-b//5)
    xs = [f[0] for f in admissible(b) if f[0] != m-2]
    umin = int(0.293*M)+1; us = list(range(umin, L-umin+1))
    if not us: continue
    step = max(1, len(us)//nu)
    K0, K1 = int(0.15*M)+1, int(0.29*M)
    for x in xs:
        for high in (True, False):
            a, c = (m-2, x) if high else (x, m-2)
            if high: cube = {high_cu(b, a, k+1) for k in range(K0, K1)}
            else: cube = {low_cu(b, c, s-1) for s in range(K0, K1)}   # position -s  <->  b-adic digit s-1
            A_, B_, C_ = Fr(a*a, m), Fr(2*a*c, m), Fr(c*c, m)
            ints = [(-C_) % 4, (C_-B_) % 4, (B_-A_) % 4, A_ % 4]
            nonres = [0, 1, 2] if high else [1, 2, 3]
            for u in us[::step]:
                v = L-u; S = segs(b, a, c, u, v); stats['words'] += 1
                sqc = sum(len(S[i].keys() & S[j].keys()) for i in range(4) for j in range(i+1, 4))
                ch = sum(len(S[i].keys() & cube) for i in nonres)
                stats['cube_hits_min'] = ch if stats['cube_hits_min'] is None else min(stats['cube_hits_min'], ch)
                if sqc == 0:
                    stats['sq_free'] += 1
                    xs3 = sorted(float(ints[i]) for i in nonres)
                    ok7 = 1.21 < xs3[0] < 1.96 and 2.48 < xs3[1] < 3.03
                    if not ok7: stats['seven_viol'] += 1
                    print("SQUARE-FREE", b, a, c, u, v, "high" if high else "low", "intercepts", [round(z, 3) for z in xs3], "(7) ok" if ok7 else "(7) VIOLATED", "cube-box hits", ch, flush=True)
                    if ch == 0: stats['final_free'] += 1
print(stats)
