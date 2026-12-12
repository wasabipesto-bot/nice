"""T4b: independent re-implementation of the all-shifts box certificate (no early exit): for core primes P (M = 2P),
slopes V = actual nonresonant square-segment slopes of the R1 words (computed from the digits a, c, not from the advisor's
formulas: c^2/4, 2U - c^2/4, 2U - a^2/4, a^2/4 with U = ac/4, reduced mod M), boxes H1, H2 (high cube, k/M in (0.15,0.29),
Z in (0.005,0.285) / (0.61,0.90)) and L (low cube, s/M in (0.15,0.29), Z in (0.715,0.960)); max circular gap of
{V^{-1} z mod M} must be < 0.288 M.  Also checks that the actual slopes lie (up to sign) in the advisor's slope set."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from core import core_bases, admissible
from math import gcd
lo, hi, every = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
worst = 0; nP = 0; notin = 0; fails = 0
for idx, b in enumerate(core_bases(lo, hi)):
    if idx % every: continue
    m = b-1; M = m//4; P = M//2; nP += 1
    w = next(pow(g, (P-1)//3, P) for g in range(2, 100) if pow(g, (P-1)//3, P) != 1)
    adv = set()
    for R in (w, w*w % P):
        for t in (-1, 1):
            for V in (R, 2*t+(2*t-1)*R, 2*t-1+2*t*R):
                adv.add(V % P); adv.add((-V) % P)
    slopes = set()
    for x in [f[0] for f in admissible(b) if f[0] != m-2]:
        for a, c in ((m-2, x), (x, m-2)):
            R_, T_, U_ = c*c//4, a*a//4, a*c//4
            sl = [R_, 2*U_-R_, 2*U_-T_, T_]
            nonres = [0, 1, 2] if a == m-2 else [1, 2, 3]
            for i in nonres:
                V = sl[i] % M
                if V % P not in adv: notin += 1
                slopes.add(V)
    for name, sign, h0, h1 in (("H1", 1, 0.005, 0.285), ("H2", 1, 0.61, 0.90), ("L", -1, 0.715, 0.960)):
        zs = []
        for k in range(int(0.15*M)+1, int(0.29*M)+1):
            if not (0.15*M < k < 0.29*M): continue
            z = (-k*k + sign*4*k - 2) % M
            if h0*M < z < h1*M: zs.append(z)
        for V in slopes:
            if gcd(V, M) != 1: fails += 1; continue
            iv = pow(V, -1, M); pts = sorted({iv*z % M for z in zs})
            gap = max([pts[0]+M-pts[-1]] + [y-x for x, y in zip(pts, pts[1:])])
            worst = max(worst, gap/M)
            if gap >= 0.288*M: fails += 1; print("GAP FAIL", b, P, name, V, gap/M, flush=True)
print(f"primes {nP}; actual slopes outside the advisor's set: {notin}; box failures {fails}; worst max-gap/M {worst:.4f} (need < 0.288)")
