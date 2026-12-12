"""X10: the switch budget of section 9 for actual macro data: B_* = (P/2) max_c sum_j |beta_{j,c}| (Lemma 7.6),
J = (p+1)(p+2) B_*, n_s = 2pJ, and log10 T with T = G 16^(3 n_s + 1)."""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from cb import *
from x2_root import build
from x4_fmap import Macro
for (b, q) in [(6, 6), (8, 8), (12, 4)]:
    I = build(b, q, 1, "full", seed=3)
    p, d, P, m = I["p"], I["d"], I["P"], I["m"]
    xs1, Vu = generic_offsets(q, 1)
    t = [Fr(x, Vu) for x in xs1]
    Mac = Macro(b, m, I["C"], I["Dm"], I["Hc"], q)
    alpha, beta = Mac.F_affine(t, P)
    Bstar = Fr(P, 2) * max(sum(abs(beta[j][c]) for j in range(min(p, q))) for c in range(b))
    J = (p + 1) * (p + 2) * math.ceil(Bstar)
    ns = 2 * p * J
    log10T = (3 * ns + 1) * math.log10(16) + 4
    print(f"b={b} q={q} m={m} P=d^3={P}: B_* = {float(Bstar):.0f}, J = {J}, n_s = 2pJ = {ns}, log10 T > {log10T:.3g}")
