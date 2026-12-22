"""Tests A and B of the advisor's turn-1 answer (collinearity lemma, exact tangent linearisation of floors).

Usage: python3 -I t1_collinear.py A            (test A: b=25, J=[H-1000,H), p=5, q=9, T=50)
       python3 -I t1_collinear.py B b p q T    (test B: whole root interval of base b in blocks of T)

Everything is exact integer arithmetic. For a block n = a + u, 0 <= u < T:
  square: F = (a+u)^2 / D, G = (a^2 + 2au) / D, E = (T-1)^2 / D,            D = b^p
  cube:   F = (a+u)^3 / D, G = (a^3 + 3a^2 u) / D, E = (3a(T-1)^2 + (T-1)^3) / D, D = b^q
Dangerous points S = {(u, z) : G(u) <= z <= G(u) + E}. The lemma: if T*E < 1 they are collinear, and
floor(F(u)) = floor(G(u)+E) if F(u) >= h(u) else floor(G(u)), h = line through the extreme points of S.
"""
import sys
from math import gcd

import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import root_range  # noqa: E402


def block(a, T, D, e):
    """Return (ok_collinear, n_points, mismatches, sign_runs, uncorrected_mismatches, te_ok) for one power."""
    if e == 2:
        Gn = lambda u: a * a + 2 * a * u
        Fn = lambda u: (a + u) ** 2
        En = (T - 1) ** 2
    else:
        Gn = lambda u: a ** 3 + 3 * a * a * u
        Fn = lambda u: (a + u) ** 3
        En = 3 * a * (T - 1) ** 2 + (T - 1) ** 3
    te_ok = (T - 1) * En < D  # (T-1)E < 1, the area condition of the proof
    S = []
    for u in range(T):
        g = Gn(u)
        z = -((-g) // D)  # ceil(g / D)
        while z * D <= g + En:
            S.append((u, z))
            z += 1
    # collinearity of all points
    col = True
    if len(S) >= 3:
        (u0, z0), (u1, z1) = S[0], S[-1]
        for (u, z) in S:
            if (u1 - u0) * (z - z0) - (z1 - z0) * (u - u0) != 0:
                col = False
                break
    # line h through extreme points (by u, then z); horizontal if one point / same u
    mism = 0
    unc = 0
    runs = 0
    if S:
        (u0, z0), (u1, z1) = min(S), max(S)
        if u1 == u0:
            hnum = lambda u: z0  # horizontal
            hden = 1
        else:
            # h(u) = z0 + (z1 - z0)(u - u0)/(u1 - u0)
            hden = u1 - u0
            hnum = lambda u: z0 * hden + (z1 - z0) * (u - u0)
        prev = None
        for u in range(T):
            f = Fn(u)
            g = Gn(u)
            above = f * hden >= hnum(u) * D  # F(u) >= h(u)
            if prev is not None and above != prev:
                runs += 1
            prev = above
            corr = (g + En) // D if above else g // D
            if corr != f // D:
                mism += 1
            if g // D != f // D:
                unc += 1
    else:
        for u in range(T):
            if Gn(u) // D != Fn(u) // D:
                mism += 1
                unc += 1
    return col, len(S), mism, runs + 1, unc, te_ok


def test_A():
    b, p, q, T = 25, 5, 9, 50
    H = b ** 5
    lo = H - 1000
    exact = unc = corr = 0
    for a in range(lo, H, T):
        D2, D3 = b ** p, b ** q
        for u in range(min(T, H - a)):
            n = a + u
            s_ex = (n * n // D2) % b
            c_ex = (n ** 3 // D3) % b
            exact += s_ex == c_ex
            # uncorrected tangent at left endpoint
            s_un = ((a * a + 2 * a * u) // D2) % b
            c_un = ((a ** 3 + 3 * a * a * u) // D3) % b
            unc += s_un == c_un
        # corrected: via block() consistency (mismatch count) -> corrected digits equal exact ones
    # corrected count: verify block() reports zero mismatches on every block
    bad = 0
    for a in range(lo, H, T):
        for (D, e) in ((b ** p, 2), (b ** q, 3)):
            col, npts, mism, runs, un, te = block(a, T, D, e)
            bad += mism
    print(f"test A: exact count {exact}; uncorrected tangent count {unc}; corrected mismatches (digits) {bad}"
          f" -> corrected count {exact if bad == 0 else 'n/a'}")
    # the advisor's breakdown by cube digit, t = H - n
    from collections import Counter
    ranges = Counter()
    eq = Counter()
    for t in range(1, 1001):
        n = H - t
        c = (n ** 3 // b ** q) % b
        ranges[c] += 1
        eq[c] += ((n * n // b ** p) % b) == c
    print("cube digit: (#t, equalities)", {c: (ranges[c], eq[c]) for c in sorted(ranges)})
    n = H - 362
    print("t=362: exact cube digit", (n ** 3 // b ** q) % b, "; tangent at t=400 (n=H-400) gives",
          (((H - 400) ** 3 + 3 * (H - 400) ** 2 * 38) // b ** q) % b)


def test_B(b, p, q, T):
    lo, hi = root_range(b)
    blocks = noncol = mism = unc_blocks = 0
    maxruns = 0
    te_fail = 0
    maxpts = 0
    for a in range(lo, hi, T):
        TT = min(T, hi - a)
        blocks += 1
        runs_tot = 0
        bad_unc = False
        for (D, e) in ((b ** p, 2), (b ** q, 3)):
            col, npts, m, runs, un, te = block(a, TT, D, e)
            noncol += not col
            mism += m
            te_fail += not te
            maxpts = max(maxpts, npts)
            runs_tot += runs
            bad_unc |= un > 0
        unc_blocks += bad_unc
        maxruns = max(maxruns, runs_tot - 1)  # merged pieces <= runs2 + runs3 - 1
    print(f"test B b={b} p={p} q={q} T={T}: roots [{lo},{hi}) blocks {blocks}; area condition fails {te_fail};"
          f" non-collinear {noncol}; corrected floor mismatches {mism}; blocks where the uncorrected tangent errs"
          f" {unc_blocks}; max dangerous points {maxpts}; max merged pieces (upper bound) {maxruns}")


if __name__ == '__main__':
    if sys.argv[1] == 'A':
        test_A()
    else:
        test_B(*map(int, sys.argv[2:6]))
