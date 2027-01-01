# Referee A, PR 340: an admissible point of wide_lower at s = 1 (b = 10), T = s = 1, gamma = 100, M = 1, N = 10^4.
# Exact integer/rational arithmetic; a lower bound on #good valid for EVERY real xi (each maximal piece [l, r) of the
# good set holds at least floor((r-l)N) grid points (j+xi)/N).
from fractions import Fraction as F
from itertools import combinations
from math import isqrt, pi, sqrt

b, s, N = 10, 1, 10 ** 4
S = 10 ** 30

def icbrt(x):
    lo, hi = 0, 1
    while hi ** 3 <= x:
        hi *= 2
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** 3 <= x:
            lo = m
        else:
            hi = m
    return lo

pts = []  # (lower, upper) rational bounds of each breakpoint inside (1/2, 199/200)
for k in range(1, 10):
    r = isqrt(k * S * S // 10)
    pts.append((F(r, S), F(r + 1, S)))
    r3 = icbrt(k * S ** 3 // 10)
    pts.append((F(r3, S), F(r3 + 1, S)))
L0, R0 = F(1, 2), F(199, 200)
pts = sorted(q for q in pts if q[1] > L0 and q[0] < R0)
# all breakpoints strictly inside, separated
assert all(q[0] > L0 and q[1] < R0 for q in pts)
assert all(pts[i][1] < pts[i + 1][0] for i in range(len(pts) - 1))
bounds = [(L0, L0)] + pts + [(R0, R0)]
pieces = []
for i in range(len(bounds) - 1):
    lu = bounds[i][1]       # upper bound of the left end
    rl = bounds[i + 1][0]   # lower bound of the right end
    t = (lu + rl) / 2
    a, c = int(10 * t * t), int(10 * t ** 3)
    # the pair is constant on the open piece: check at both inner bounds as well
    assert (int(10 * lu * lu), int(10 * lu ** 3)) == (a, c) or i == 0
    assert (int(10 * rl * rl), int(10 * rl ** 3)) == (a, c) or i == len(bounds) - 2
    pieces.append((lu, rl, a, c))
print("pieces (left, right, digit of t^2, digit of t^3):")
for q in pieces:
    print("  %.6f %.6f %d %d" % (float(q[0]), float(q[1]), q[2], q[3]))

wide = 4950  # ceil(9950 - xi) - ceil(5000 - xi) for every xi in [0,1)
best = None
rows = []
for size in (7, 8, 9, 10):
    for Z in combinations(range(10), size):
        Zs = set(Z)
        g = sum(int((r - l) * N) for (l, r, a, c) in pieces if a in Zs and c in Zs and a != c)
        p1 = F(size * (size - 1), 100)
        ratio = F(g, wide) / p1
        rows.append((ratio, Z, g))
rows.sort()
delta = rows[0][0]
print("alphabets:", len(rows), " min share_low/p_1 =", delta, "=", float(delta), "at Z =", rows[0][1], "g_low =", rows[0][2])
L = int(delta * N / (8 * 4 ** s))
print("L = floor(delta N / 32) =", L)
Cc = 96 + 40 * pi + 72 * pi ** 2 + sqrt(16 * pi ** 2 + 1024 * pi + 837)
print("threshold (4 M C/delta)^(1/25) with M=1:", (4 * Cc / float(delta)) ** (1 / 25), "<= 10")

# exact count at xi = 0 for every alphabet; the conclusion and the mutant without the 8
def good0(Zs):
    cnt = 0
    for j in range(5000, 9950):
        a = (10 * j * j) // (N * N)
        c = (10 * j ** 3) // (N ** 3)
        if a in Zs and c in Zs and a != c:
            cnt += 1
    return cnt
fails_mut = 0
minexact = None
for ratio, Z, g in rows:
    e = good0(set(Z))
    assert e >= g >= L
    minexact = e if minexact is None else min(minexact, e)
    if e < int(delta * N / 4 ** s):
        fails_mut += 1
print("exact #good at xi=0: min", minexact, "; conclusion L <=", minexact)
print("mutant rowsNeeded without the 8: floor(delta N/4) =", int(delta * N / 4), "; alphabets below it at xi=0:", fails_mut)
