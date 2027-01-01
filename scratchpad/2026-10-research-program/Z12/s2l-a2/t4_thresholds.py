"""t4_thresholds.py -- S2L-A2 Part 2: joint satisfiability of the complete list (b1)-(b12) for all large b.

Every condition is evaluated in natural logarithms at b = e^x with 60-digit decimal arithmetic (b itself is
represented: exponents up to 10^17 are inside the decimal range).  The integer parameters are replaced by their
worst-case ends: G in [0.6 eta (b-1) - 1, 0.6 eta (b+3)], w in [G/8 - 1, G/8], v in [G/2 - 1, G/2],
L in [(b-1)/5, (b+3)/5], ln H in [C0 b - ln 2, C0 b], ln B = (G/1000) ln b, ln tau = (G/(2*10^5)) ln b.
Each condition is affine in (G, w, v, L, ln H) for fixed x, so checking every corner suffices.  ln C (the constant of
Theorem 3 and Corollary 3A) is taken as 5*10^13 (S2L-A2 Part 2: ln C1 <= 0.79 * 2.2^40 < 4*10^13, numerical factors < 10^5).
Parameters: kappa = 1/8 (the final rate 2^(-G/8) <= 2^(-G/10)), kappa' = 9/64 (Theorem 3 is applied at kappa'),
eps = 1/64, rho = 2*10^-6 * eta (the largest rho of the theorem; smaller rho only helps every condition).
Output: for each (C0, eta) the least grid point x from which each condition holds on the whole grid up to 10^18.25,
and the joint threshold.  A condition that fails at the top of the grid is reported as FAILS.
"""
from decimal import Decimal as Dm, getcontext, MAX_EMAX, MIN_EMIN
import itertools
getcontext().prec = 60
getcontext().Emax = MAX_EMAX
getcontext().Emin = MIN_EMIN
LN2 = Dm(2).ln(); LN3 = Dm(3).ln(); LN5 = Dm(5).ln()
LNC = Dm(5) * Dm(10) ** 13


def corners(x, eta):
    b = x.exp()
    Glo = Dm('0.6') * eta * (b - 1) - 1
    Ghi = Dm('0.6') * eta * (b + 3)
    for G in (Glo, Ghi):
        for w in (G / 8 - 1, G / 8):
            for v in (G / 2 - 1, G / 2):
                for L in ((b - 1) / 5, (b + 3) / 5):
                    yield b, G, w, v, L


def conds(x, C0, eta, rho, kap, kap2, eps):
    """Return dict name -> True/False (condition holds at every corner)."""
    out = {}
    def chk(name, val):
        out[name] = out.get(name, True) and bool(val)
    for b, G, w, v, L in corners(x, eta):
        for lnH in (C0 * b - LN2, C0 * b):
            lnB = G * x / 1000
            lntau = G * x / (2 * 10 ** 5)
            lnl = x - LN2                         # ln ell, ell = b/2
            # (b1)
            chk('b1 ell^w > B', w * lnl > lnB)
            chk('b1 Dmin > 2B^5 b^2w', (2 * L - 1) * x > LN2 + 5 * lnB + 2 * w * x)
            chk('b1 w >= 1', w >= 1)
            chk('b1 G >= 0.59 eta b', G >= Dm('0.59') * eta * b)
            chk('b1 W_j >= G', 2 * L - 1 - 2 * G >= G)
            # (b2)
            chk('b2 H^4 <= b^G/5', 4 * lnH + LN5 <= G * x)
            # (b3)  ceil(log_b(8 B^3)) <= (G - w)/2 : use log_b(8) + 3G/1000 + 1
            chk('b3', Dm(8).ln() / x + 3 * G / 1000 + 1 <= (G - w) / 2)
            # (b4)
            chk('b4 eps_b <= eps/2', 2 * (4 + x).ln() / x <= eps / 2)
            # (b5)
            chk('b5a', Dm(10 ** 4).ln() + 5 * lnH + 8 * lnB - v * x <= -G * LN2)
            chk('b5b', Dm(10 ** 4).ln() + 4 * lnH + 10 * lnB + (w + 6 - L) * x <= -G * LN2)
            # (b6)
            chk('b6a 2B+2 <= b^v', (2 * lnB.exp() + 2).ln() <= v * x if lnB < 1000 else LN2 + lnB + Dm('1e-9') <= v * x)
            lnB2 = (LN2 + lnB) if lnB > 50 else (2 * lnB.exp() + 2).ln()
            chk('b6b (3+ln(2B+2))^2 <= b^3', 2 * (3 + lnB2 + Dm('1e-9')).ln() <= 3 * x)
            # (b7)
            chk('b7 300H^7B^3 4^G <= b^(G/4)', Dm(300).ln() + 7 * lnH + 3 * lnB + G * 2 * LN2 <= G * x / 4)
            # Corollary 3A: C b^4 2^(rho b/2) 59 (H/2)^(-1/40) 2^(2 eps w) (2w+20) <= e^(-100 b)
            chk('b8 Cor. 3A: Case A <= e^(-100b)', LNC + 4 * x + rho * b * LN2 / 2 + Dm(59).ln() - (lnH - LN2) / 40
                + 2 * eps * w * LN2 + (2 * w + 20).ln() <= -100 * b)
            # (b9) 2^919 b^4 tau^182 <= B
            chk('b9 2^919 b^4 tau^182 <= B', 919 * LN2 + 4 * x + 182 * lntau <= lnB)
            # (b10) b^(1/6) >= 3 and b^(L-2)/16 >= B
            chk('b10 b^(1/6) >= 3', x / 6 >= LN3)
            chk('b10 b^(L-2)/16 >= B', (L - 2) * x - Dm(16).ln() >= lnB)
            # (b11) balance
            chk('b11 balance', (4 * b).ln() + 4 * C0 * b + b * (4 + x).ln() + rho * b * x + 101 * b <= lntau)
            # (b12) final combination
            chk('b12a 3C b^4 2^(-kappa2 G) <= 2^(-kappa G)', LN3 + LNC + 4 * x <= (kap2 - kap) * G * LN2)
            chk('b12b 3 b^(-G/2) <= 2^(-kappa G)', LN3 - G * x / 2 <= -kap * G * LN2)
            chk('b12c 3 e^(-101b) <= 2^(-kappa G)', LN3 - 101 * b <= -kap * G * LN2)
    return out


def run(C0, eta):
    rho = Dm(2) * Dm(10) ** -6 * eta
    kap, kap2, eps = Dm(1) / 8, Dm(9) / 64, Dm(1) / 64
    assert rho <= eps * eta / 8
    grid = [Dm(10) ** (Dm(k) / 20) for k in range(20, 366)]      # x = ln b from 10 to 10^18.25
    res = [conds(x, C0, eta, rho, kap, kap2, eps) for x in grid]
    names = list(res[0].keys())
    thr = {}
    for n in names:
        if not res[-1][n]:
            thr[n] = None; continue
        i = len(grid) - 1
        while i > 0 and res[i - 1][n]:
            i -= 1
        thr[n] = grid[i]
    print(f"C0 = {C0}, eta = {eta}, rho = {rho:.3E}, kappa = 1/8, kappa' = 9/64, eps = 1/64, ln C = 5E13")
    for n in names:
        print(f"  {n:48s} holds for ln b >= {('%.4E' % thr[n]) if thr[n] is not None else 'FAILS at the top of the grid'}")
    if all(thr[n] is not None for n in names):
        j = max(thr[n] for n in names)
        k = grid.index(j)
        ok = all(all(r.values()) for r in res[k:])
        print(f"  JOINT: every condition holds on the whole grid from ln b = {j:.4E} to 1.78E18: {ok}")
    else:
        print("  JOINT: EMPTY on the grid")
    print()


if __name__ == '__main__':
    for C0 in (Dm(100000001), Dm(10 ** 8)):
        for eta in (Dm(1) / 20, Dm(1) / 100, Dm(1) / 1000):
            run(C0, eta)
    # the consumer's entropy condition at the theorem's rate
    import math
    def Hn(p): return -p * math.log(p) - (1 - p) * math.log(1 - p)
    print("Consumer (Lean split): need c1 > H(rho/2) + (rho/2) ln 2 with c1 < (0.59 kappa eta - rho/2) ln 2 available")
    for eta in (1 / 20, 1 / 100, 1e-3, 1e-6):
        for kap in (1 / 10, 1 / 8, 0.15):
            rho_max = 2e-6 * eta
            lhs = Hn(rho_max / 2) + rho_max / 2 * math.log(2); rhs = (0.59 * kap * eta - rho_max / 2) * math.log(2)
            # largest rho in (0, rho_max] that works (bisection on a log scale)
            lo, hi = 1e-300, rho_max
            f = lambda r: Hn(r / 2) + r / 2 * math.log(2) < (0.59 * kap * eta - r / 2) * math.log(2)
            best = rho_max if f(rho_max) else None
            if best is None:
                for _ in range(200):
                    mid = math.sqrt(lo * hi)
                    if f(mid): lo = mid
                    else: hi = mid
                best = lo
            print(f"  eta={eta:.0e} kappa={kap:.3f}: at rho = 2e-6 eta: {lhs:.3e} vs {rhs:.3e} ({'holds' if lhs < rhs else 'fails'}); works for every rho <= {best:.3e}")
