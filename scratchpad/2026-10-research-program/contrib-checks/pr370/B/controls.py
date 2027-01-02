"""Referee B, pull request 370: the counts reported in NOTES.md for check.py, with own code.

Reported: 400 line comparisons; at b = B = 216, 225 square-fast and 1,044 cube-fast row-and-K
combinations; 5,076 history checks; at slope one 100 repeats in 100 units.
The power-grid control of the notes (as described there): every fast unit k of the piece, slow
index n = floor G(k), parents (P, Q) = (k div b, n div b), units leaving the slow parent or with a
parent index below b/8 dropped, a unit kept only when it is a sure success with fast length at most
19/25 (portion at the unit start if G(k + 19/25) <= n + 1, at the crossing if G(k + 6/25) >= n + 1),
grouped by (P, Q); for K in (4, 8, 16, 32, 64) a group counts when the slope restriction 1 - 1/K
holds at the far end of the group (exact powers).  Integer comparisons only (rational arguments are
cleared of denominators).
"""
from fractions import Fraction as Fr
from collections import defaultdict
from math import floor


def G_ge(f, s, m, x, y):
    """G(x) >= y for G(x) = m (x/m)^(s/f), x, y >= 0 rationals: x^s m^(f-s) >= y^f"""
    x, y = Fr(x), Fr(y)
    lhs = x ** s * Fr(m) ** (f - s)
    return lhs >= y ** f


def cmp(f, s, m, x, y):
    """sign of G(x) - y"""
    d = Fr(x) ** s * Fr(m) ** (f - s) - Fr(y) ** f
    return (d > 0) - (d < 0)


def floorG(f, s, m, k):
    lo, hi = 0, m + 1
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if G_ge(f, s, m, k, mid):
            lo = mid
        else:
            hi = mid
    return lo


def grid(f, s, L, R, b=216):
    m = b * b
    # units k with m L^f <= k and k + 1 <= m R^f  (k < floor(m R^f))
    kmin = -((-Fr(m) * L ** f).numerator // (Fr(m) * L ** f).denominator)
    ktop = floor(Fr(m) * R ** f)
    groups = defaultdict(list)
    for k in range(kmin, ktop):
        n = floorG(f, s, m, k)
        P, i = divmod(k, b)
        Q = n // b
        if 8 * P < b or 8 * Q < b:
            continue
        if cmp(f, s, m, k + 1, b * (Q + 1)) > 0:
            continue  # G(k+1) > b(Q+1): leaves the slow parent
        if cmp(f, s, m, k + Fr(19, 25), n + 1) <= 0:
            j = n - b * Q          # G(k + 19/25) <= n + 1
        elif cmp(f, s, m, k + Fr(6, 25), n + 1) >= 0:
            j = n + 1 - b * Q
        else:
            continue
        groups[P, Q].append((i, j))
    rows = hist = reps = peak = 0
    for K in (4, 8, 16, 32, 64):
        h = 1 - Fr(1, K)
        for (P, Q), pairs in groups.items():
            first = Fr(b * P + pairs[0][0], m)
            last = Fr(b * P + pairs[-1][0] + 1, m)
            # slope (3/2) t on the square piece (x = t^2), 2/(3t) on the cube piece (x = t^3)
            if f == 2 and not (last <= (2 * h / 3) ** 2):
                continue
            if f == 3 and not (first >= (2 / (3 * h)) ** 3):
                continue
            rows += 1
            eq = [i for i, j in pairs if i == j]
            if eq:
                assert eq[-1] - eq[0] < K and len(eq) <= K
            reps += len(eq)
            peak = max(peak, len(eq))
            hist += 4
    return rows, hist, reps, peak, len(groups)


def line_controls():
    n = 0
    worst = 0
    for K in (4, 8, 16, 32):
        h = 1 - Fr(1, K)
        for jj in range(100):
            c = Fr(jj, 100)
            eq = []
            for i in range(100):
                # first point of unit i with slow value >= i: t = max(i, (i - c)/h); a repeat start
                # needs t in the first half of the fast unit and h t + c in the first half of slow unit i
                t = max(Fr(i), (i - c) / h)
                if t < i + Fr(1, 2) and h * t + c < i + Fr(1, 2):
                    eq.append(i)
            if eq:
                assert eq[-1] - eq[0] < K
                worst = max(worst, len(eq))
            n += 1
    return n, worst


if __name__ == "__main__":
    n, w = line_controls()
    print(f"line comparisons: {n} (largest repeat set on these lines: {w})")
    print("slope one, G(t) = t, 100 units:", sum(1 for i in range(100) if floor(Fr(i)) == i), "repeats")
    r2 = grid(2, 3, Fr(1, 2), Fr(2, 3))
    r3 = grid(3, 2, Fr(2, 3), Fr(199, 200))
    print(f"square-fast: rows*K = {r2[0]}, histories = {r2[1]}, repeats = {r2[2]}, peak = {r2[3]}, groups = {r2[4]}")
    print(f"cube-fast:   rows*K = {r3[0]}, histories = {r3[1]}, repeats = {r3[2]}, peak = {r3[3]}, groups = {r3[4]}")
    print(f"histories total = {r2[1] + r3[1]}")
