"""r6_thresholds.py -- referee A's own evaluation of the conditions (b1)-(b12) of S2L-A2 §2.3 at the consumer's constants.
Each condition is written as slack >= 0 in natural logarithms and evaluated at b = e^x in 50-digit Decimal arithmetic,
at the worst corner of the integer parameters: G in [0.6 eta (b-1) - 1, 0.6 eta (b+3)], w in [G/8 - 1, G/8],
v in [G/2 - 1, G/2], L in [(b-1)/5, (b+3)/5], ln H in [C0 b - ln 2, C0 b] (each slack is affine in these for fixed x,
the ceiling in (b3) is replaced by y + 1, which is conservative), B = b^(G/1000), tau = b^(G/(2e5)), ln(2B+2) <= ln 4 + ln B.
Grid x = 10^(i/40) from 10 to 1e18. Prints, for each condition, the first grid point from which it holds, and whether
it ever fails again after that point (monotonicity on the grid).
"""
from decimal import Decimal as Dm, getcontext
import itertools, math
getcontext().prec = 50
getcontext().Emax = 999999999999999999
getcontext().Emin = -999999999999999999
LN2 = Dm(2).ln(); LN3 = Dm(3).ln(); LN5 = Dm(5).ln()
def conds(x, C0, eta, kappa, kappap, eps, rho, lnC):
    x = Dm(x); b = x.exp()
    out = {}
    Gs = [Dm("0.6") * eta * (b - 1) - 1, Dm("0.6") * eta * (b + 3)]
    Ls = [(b - 1) / 5, (b + 3) / 5]
    lnHs = [C0 * b - LN2, C0 * b]
    worst = {}
    for G, L, lnH in itertools.product(Gs, Ls, lnHs):
        for w, v in itertools.product([G / 8 - 1, G / 8], [G / 2 - 1, G / 2]):
            lnB = G * x / 1000
            s = {}
            s["b1 l^w>B"] = w * (x - LN2) - lnB
            s["b1 Dmin>2B^5b^2w"] = (2 * L - 1) * x - LN2 - 5 * lnB - 2 * w * x
            s["b1 w>=1"] = w - 1
            s["b1 G>=0.59eta b"] = G - Dm("0.59") * eta * b
            s["b1 W>=G"] = (2 * L - 1) - 3 * G
            s["b2"] = G * x - LN5 - 4 * lnH
            s["b3"] = (G - w) / 2 - (3 * G / 1000 + Dm(8).ln() / x + 1)   # ceil(y) <= y + 1 (conservative)
            s["b4"] = eps / 2 - 2 * (4 + x).ln() / x
            s["b5a"] = -G * LN2 - Dm(10000).ln() - 5 * lnH - 8 * lnB + v * x
            s["b5b"] = -G * LN2 - Dm(10000).ln() - 4 * lnH - 10 * lnB - (w + 6 - L) * x
            s["b6a"] = v * x - (Dm(4).ln() + lnB)
            s["b6b"] = 3 * x - 2 * (3 + Dm(4).ln() + lnB).ln()
            s["b7"] = G * x / 4 - Dm(300).ln() - 7 * lnH - 3 * lnB - G * Dm(4).ln()
            s["b8"] = -100 * b - (lnC + 4 * x + rho * b / 2 * LN2 + Dm(59).ln() - (lnH - LN2) / 40 + 2 * eps * w * LN2 + (2 * w + 20).ln())
            s["b9"] = lnB - 919 * LN2 - 4 * x - 182 * G * x / Dm(200000)
            s["b10a"] = x / 6 - LN3
            s["b10b"] = (L - 2) * x - Dm(16).ln() - lnB
            s["b11"] = G * x / Dm(200000) - ((4 * b).ln() + 4 * C0 * b + b * (4 + x).ln() + rho * b * x + 101 * b)
            s["b12a"] = (kappap - kappa) * G * LN2 - LN3 - lnC - 4 * x
            s["b12b"] = G * x / 2 - LN3 - kappa * G * LN2
            s["b12c"] = 101 * b - LN3 - kappa * G * LN2
            for k_, val in s.items():
                worst[k_] = val if k_ not in worst else min(worst[k_], val)
    return worst
C0 = Dm(100000001); lnC = Dm("5e13")
kappa = Dm(1) / 8; kappap = (kappa + Dm(5) / 32) / 2; eps = min(Dm(5) / 32 - kappap, Dm(1) / 10)
xs = [10 ** (i / 40) for i in range(40, 40 * 18 + 1)]
import sys
for eta in [Dm(1) / 20, Dm(1) / 100, Dm(1) / 1000]:
    rho = min(Dm("2e-6") * eta, eps * eta / 8)
    first = {}; relapse = {}
    for x in xs:
        wv = conds(x, C0, eta, kappa, kappap, eps, rho, lnC)
        for k_, val in wv.items():
            if val >= 0 and k_ not in first: first[k_] = x
            if val < 0 and k_ in first: relapse.setdefault(k_, x)
    print(f"eta = {eta:.6f}, rho = {rho:.3e}, kappa = 1/8, kappa' = 9/64, eps = {eps}, ln C = 5e13, C0 = 100000001")
    for k_ in sorted(first, key=lambda k: first[k]):
        print(f"   {k_:18s} holds from ln b = {first[k_]:.3e}" + (f"   RELAPSE at {relapse[k_]:.3e}" if k_ in relapse else ""))
    never = [k_ for k_ in wv if k_ not in first]
    if never: print("   never holds on the grid:", never)
    sys.stdout.flush()
    print(f"   joint threshold (grid, ratio 10^(1/40)): ln b = {max(first.values()):.4e}; relapses: {sorted(relapse) or 'none'}")
