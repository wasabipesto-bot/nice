# Referee A, PR 223: exact integer checks of the constants of the proof guide (own code; nothing contributed run).
import resource, sys
for lim in (getattr(resource, "RLIMIT_AS", None), getattr(resource, "RLIMIT_DATA", None)):
    if lim is None:
        continue
    try:
        resource.setrlimit(lim, (2 * 1024**3, 2 * 1024**3))
        print("memory bound set", lim)
    except Exception as e:
        print("memory bound not set for", lim, type(e).__name__)
from math import isqrt
from fractions import Fraction as Fr

def d_of(i, m):  # d = floor((floor(i/2) - m)/5), natural subtraction
    return max(i // 2 - m, 0) // 5

# 1. cutoffs: i <= 2N(k-3), k = floor(i/N) - l, every l in [1, lmax], from the cutoff on
def cutoff_check(N, lmax, cut, span):
    first_fail_below = None
    for i in range(cut - 3 * N, cut):
        m = i // N
        k = m - lmax
        if not (k >= 3 and i <= 2 * N * (k - 3)):
            first_fail_below = i
    bad = 0
    for i in range(cut, cut + span):
        m = i // N
        for l in (1, lmax):           # worst case is l = lmax (RHS decreasing in l)
            k = m - l
            if not (k >= 3 and i <= 2 * N * (k - 3)):
                bad += 1
    # exact smallest admissible i for l = lmax:  100m >= s + ... solved by search
    i = 1
    lo = None
    for i in range(cut - 5 * N, cut + 5 * N):
        ok = all(((i + t) // N - lmax) >= 3 and (i + t) <= 2 * N * ((i + t) // N - lmax - 3) for t in range(0, 4 * N))
        if ok:
            lo = i
            break
    return first_fail_below, bad, lo

print("rate400 cutoff (N=100, l<=801, i>=160900): last failure below, failures above in 10^6, least i from which all hold:",
      cutoff_check(100, 801, 160900, 10**6))
print("rate4000 cutoff (N=1000, l<=1130, i>=2267000):", cutoff_check(1000, 1130, 2267000, 10**6))

# 2. short_budget: 17m + 2k <= 2d whenever 100m <= i, k < m (d nondecreasing in i: test i = 100m, k = m-1)
bad = [m for m in range(1, 200001) if not (17 * m + 2 * (m - 1) <= 2 * d_of(100 * m, m))]
print("short_budget failures m<=2e5:", bad[:5])
# also i in [100m, 100m+99] for m <= 3000
bad = [(m, i) for m in range(1, 3001) for i in range(100 * m, 100 * m + 100) if not (19 * m - 2 <= 2 * d_of(i, m))]
print("short_budget failures (all i of the box) m<=3000:", bad[:5])

# 3. wide_budget: (A+1)m + k <= d when 100(A+1)m <= i, k < m
bad = [(A, m) for A in range(0, 60) for m in range(1, 3001)
       if not ((A + 1) * m + m - 1 <= d_of(100 * (A + 1) * m, m))]
print("wide_budget failures A<60, m<=3000:", bad[:5])

# 4. wide_error: (A+1)m + q + 2 <= d, q = ceil(i/20), for every i >= 100(A+1)m (not monotone: test a window)
bad = []
for A in range(0, 12):
    for m in range(1, 200):
        i0 = 100 * (A + 1) * m
        for i in range(i0, i0 + 4000):
            q = (i + 19) // 20
            if not ((A + 1) * m + q + 2 <= d_of(i, m)):
                bad.append((A, m, i))
print("wide_error budget failures A<12, m<200, 4000 depths each:", bad[:5])
# and 20q >= i
print("20*ceil(i/20) >= i for i<1e6:", all(20 * ((i + 19) // 20) >= i for i in range(10**6)))

# 5. word_error internal: with H = floor(i/2), d = floor((H-m)/5), K = H-d: m <= K, 4d <= K-m, K >= 1, H <= i-H
bad = [(i, m) for m in range(1, 400) for r in range(m, m + 3000, 7) for i in [r + m]
       if not (m <= i // 2 - d_of(i, m) and 4 * d_of(i, m) <= i // 2 - d_of(i, m) - m and i // 2 <= i - i // 2)]
print("joint/affordable side conditions failures:", bad[:5])

# 6. numeric: X^2 + XY <= 1 + 11Y on [0,1] with X <= 1 + 2Y
mx = max(((1 + 2 * Fr(t, 1000))**2 + (1 + 2 * Fr(t, 1000)) * Fr(t, 1000)) - (1 + 11 * Fr(t, 1000)) for t in range(0, 1001))
print("max of (1+2Y)^2+(1+2Y)Y-(1+11Y) on Y=t/1000:", mx, "(= 6Y^2-6Y <= 0)")
print("89 <= 5^3:", 89 <= 125, " 22 <= 5^2:", 22 <= 25, " 1 + 4*22 =", 1 + 4 * 22)

# 7. p thresholds: ceil(p^(2/5)) >= T  <=>  p^2 > (T-1)^5
for T in (160900, 2267000, 11310000):
    p0 = isqrt((T - 1)**5) + 1
    print("least p with ceil(p^(2/5)) >=", T, ":", p0, " digits", len(str(p0)))

# 8. R4 link: m = floor(i/(100(A+1))) >= 2h + 7 for l <= h when i >= 200(A+1)(h+4); h = n+1 of C4.44
bad = []
for A in range(7, 40):
    n = (A + 1)**3 + (A + 1) * (A + 2) + A + 10
    h = n + 1
    i0 = 200 * (A + 1) * (h + 4)
    for i in range(i0, i0 + 300 * (A + 1)):
        if not (i // (100 * (A + 1)) >= 2 * h + 7):
            bad.append((A, i))
print("R4 threshold implies m >= 2h+7, A in 7..39:", bad[:3])
# the least i at which m >= 2h+7: i = 100(A+1)(2h+7)
print("A=7: h =", (8**3 + 8 * 9 + 7 + 10) + 1, " i needed", 100 * 8 * (2 * ((8**3 + 8 * 9 + 17) + 1) + 7))

# 9. obstruction (p=5, m=3, k=1, R=c=1): phase (30 w2 - 10 w3)/125, directions (2a, 3a^2)
for a in (2, 27):
    print("a =", a, " change along line:", (30 * 2 * a - 10 * 3 * a * a) % 125)
print("grid shift (5,0) change:", (30 * 5) % 125, "  27-2 =", 25, " divides p^k=5 in Z/125?", 5 % 25 == 0)
print("det 6c^2 a a'(a'-a) mod 125:", (6 * 2 * 27 * 25) % 125)
# within one block (v fixed) the p^k = 5 directions a = 2 + 5u, u < 5: pairwise spans contain the grid?
def spans(a, b, p=5, m=3, k=1):
    N = p**m
    imgs = set(((2 * a * x + 2 * b * y) % N, (3 * a * a * x + 3 * b * b * y) % N) for x in range(N) for y in range(N))
    return all(((p**k * s) % N, (p**k * t) % N) in imgs for s in range(N) for t in range(N))
print("block v=0 pairwise span grid:", all(spans(2 + 5 * u, 2 + 5 * w) for u in range(5) for w in range(5) if u != w))
print("cross-block 2 vs 27 spans grid:", spans(2, 27))
