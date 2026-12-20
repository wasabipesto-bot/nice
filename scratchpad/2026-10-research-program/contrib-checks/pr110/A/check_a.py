# PR 110 referee A: own exact checks (Python stdlib only). Written from the mathematics of PROOF.md.
from fractions import Fraction as Fr
from math import gcd, isqrt, cos, sin, pi
import cmath

def log_bounds(n, d, terms=60):
    """Rigorous rational enclosure of log(n/d), n > d > 0, via 2*atanh(x), x = (n-d)/(n+d)."""
    x = Fr(n - d, n + d)
    s = Fr(0); p = x
    for i in range(terms):
        s += 2 * p / (2 * i + 1)
        p *= x * x
    # tail: sum_{i>=terms} 2 x^(2i+1)/(2i+1) <= 2 p/(2*terms+1) / (1 - x^2)
    tail = 2 * p / (2 * terms + 1) / (1 - x * x)
    return s, s + tail

def exp_neg_bounds(q, terms=40):
    """Rigorous enclosure of exp(-q) for 0 < q <= 1 by alternating partial sums."""
    s = Fr(0); t = Fr(1); sums = []
    for i in range(terms):
        s += t; sums.append(s); t *= -q / (i + 1)
    # consecutive partial sums bracket the value (terms decreasing in modulus for q <= 1)
    a, b = sums[-1], sums[-2]
    return min(a, b), max(a, b)

print("== 1. constants")
l54 = log_bounds(5, 4); l52 = log_bounds(5, 2); l5 = log_bounds(5, 1)
# exponent: J + (1/5)log(1/5) + (2/5)log(4/5), J = (4/5)log(4/5) - (2/5)log(2/5) - 2/5
# as -cost: cost = -(4/5)(-log(5/4)) ... compute cost = -[ -(4/5)l54 + (2/5)l52 - 2/5 - (1/5)l5 - (2/5)l54 ]
lo = -(-Fr(4, 5) * l54[0] + Fr(2, 5) * l52[1] - Fr(2, 5) - Fr(1, 5) * l5[0] - Fr(2, 5) * l54[0])
hi = -(-Fr(4, 5) * l54[1] + Fr(2, 5) * l52[0] - Fr(2, 5) - Fr(1, 5) * l5[1] - Fr(2, 5) * l54[1])
lo, hi = min(lo, hi), max(lo, hi)
print("cost in [%.12f, %.12f]" % (float(lo), float(hi)))
# closed form claimed here: cost = 2/5 + log(5/4)
cf = (Fr(2, 5) + l54[0], Fr(2, 5) + l54[1])
print("2/5+log(5/4) in [%.12f, %.12f]" % (float(cf[0]), float(cf[1])))
assert hi - lo < Fr(1, 10**15)
assert abs(lo - cf[0]) < Fr(1, 10**14)
assert Fr(62314355, 10**8) < lo and hi < Fr(62314356, 10**8) and hi < Fr(624, 1000)
print("margin 0.624 - cost >= %.9f" % float(Fr(624, 1000) - hi))
e12 = exp_neg_bounds(Fr(1, 2)); e1 = exp_neg_bounds(Fr(1))
ext = (Fr(4, 5) - Fr(2, 5) * e12[1], Fr(4, 5) - Fr(2, 5) * e12[0])
allc = (ext[0] + Fr(1, 5) - Fr(1, 5) * e1[1], ext[1] + Fr(1, 5) - Fr(1, 5) * e1[0])
print("ext = 2/5+2/5(1-e^-1/2) in [%.12f, %.12f], margin over .5573 >= %.9f" % (float(ext[0]), float(ext[1]), float(ext[0] - Fr(5573, 10**4))))
print("all = ext+1/5(1-e^-1) in [%.12f, %.12f], margin over .6838 >= %.9f" % (float(allc[0]), float(allc[1]), float(allc[0] - Fr(6838, 10**4))))
assert ext[0] > Fr(5573, 10**4) and allc[0] > Fr(6838, 10**4)
# independent cross-check: J by a Riemann sum bracket of the decreasing integrand log(4/5 - x) on [0, 2/5]
import math
n = 200000
up = sum(math.log(0.8 - 0.4 * i / n) for i in range(n)) * 0.4 / n
dn = sum(math.log(0.8 - 0.4 * (i + 1) / n) for i in range(n)) * 0.4 / n
print("J float bracket [%.9f, %.9f]; closed form %.9f" % (dn, up, 0.8 * math.log(0.8) - 0.4 * math.log(0.4) - 0.4))
# digit factor bound of 4.1 at L/b -> 1/5
for b in [10**3, 10**6, 10**9]:
    L = (b + 3) // 5
    v = (Fr(1) / Fr(18, 10) + Fr(L, b)) / (1 - Fr(L, b))
    print("4.1 factor bound b=%d: %.6f" % (b, float(v)))
    assert v < Fr(96, 100)

print("== 2. top-word scale exponents (12*exponent = 12l + (j-1)t, t = 12 kappa)")
for off, t in [(2, 2), (3, 5), (4, 7), (5, 10)]:
    assert sum(1 + (j * t) // 12 for j in (2, 3)) == off
    fr = sorted({((j - 1) * t) % 12 for j in (2, 3)})
    pts = fr + [12]
    gaps = [pts[0]] + [pts[i + 1] - pts[i] for i in range(len(fr))]
    print("kappa=%d/12: frac parts (x/12) %s, min gap %d/12 (claim >= 1/12)" % (t, fr, min(gaps)))
    assert min(gaps) >= 1 and all(j * t % 12 for j in (2, 3))

print("== 3. lengths of n^j on [HP,(H+1)P): no power of b in (H^j, (H+1)^j]")
def iroot(x, k):
    r = int(round(x ** (1.0 / k))) if x < 2**1000 else 1 << (x.bit_length() // k)
    # Newton-safe integer k-th root
    lo, hi = 0, 1 << (x.bit_length() // k + 2)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid ** k <= x: lo = mid
        else: hi = mid - 1
    return lo
bad = []
for b in list(range(7, 2000)) + [2**k for k in range(11, 400, 7)]:
    if b % 5 == 1: continue
    m = (b + 3) // 5 - 1
    t = {2: 2, 3: 5, 4: 7, 5: 10}[b - 5 * m]
    H = iroot(b ** t, 12)  # floor(b^(t/12))
    ok = True
    for j in (2, 3):
        lo_, hi_ = H ** j, (H + 1) ** j - 1
        Lj = 0; x = lo_
        while x: x //= b; Lj += 1
        Lh = 0; x = hi_
        while x: x //= b; Lh += 1
        if Lj != Lh or Lj != (j * t) // 12 + 1: ok = False
    if not ok: bad.append(b)
print("bases (<2000, and 2^k) where the length claim fails:", len(bad), "largest", max(bad) if bad else None)

print("== 4. 4.1 small-denominator digit lemma, exhaustive small cases")
def dist(x):  # ||x|| for Fraction
    f = x - (x.numerator // x.denominator)
    return min(f, 1 - f)
cnt = 0
for b in [11, 12, 13, 16, 17, 25, 32]:
    for A in ([1, 2] if b <= 13 else [1]):
        k = A + 2
        for d in range(2, b ** A + 1):
            if gcd(d, b) != 1: continue
            for g in range(1, d):
                if gcd(g, d) != 1: continue
                # positions i = 0.. k-1 starting anywhere: by periodicity test all starting residues
                x = Fr(g, d)
                seen = 0
                for i0 in range(d):  # b^i g mod d cycles; testing all i0 < d covers all
                    xs = [Fr((g * pow(b, i0 + i, d)) % d, d) for i in range(k)]
                    assert any(dist(y) >= Fr(9, 10 * b) for y in xs), (b, A, d, g, i0)
                    cnt += 1
                    if i0 > 5: break
print("windows tested:", cnt, "no failure")

print("== 5. 4.1 joint denominator and two-difference bound, exact small cases")
def tau(n): return sum(1 for i in range(1, n + 1) if n % i == 0)
mx = 0; c5 = 0
for b in [4, 5, 7, 8, 9, 11, 13, 16]:
    Q = b - 1
    for d in range(2, 30):
        if gcd(d, b) != 1: continue
        for r in [0, 1, Q - 1, 2 % Q]:
            for g3 in range(d):
                for g2 in range(d):
                    if gcd(gcd(g2, g3), d) != 1: continue
                    c3 = Fr(g3 * Q**3, d); c2 = Fr(Q**2 * (g2 + 3 * r * g3), d)
                    d3, d2 = c3.denominator, c2.denominator
                    lcm = d3 * d2 // gcd(d3, d2)
                    assert (lcm * Q**3) % d == 0
                    K = sum(cmath.exp(2j * pi * ((g2 * (r + Q * z)**2 + g3 * (r + Q * z)**3) % d) / d) for z in range(d)) / d
                    rhs = 6 * tau(d3) / d3
                    assert abs(K)**4 <= rhs + 1e-9
                    if d3 > 1: mx = max(mx, abs(K)**4 * d3 ** 0.5)
                    c5 += 1
print("pairs:", c5, "max |K|^4*sqrt(d3) over d3>1: %.3f (claim <= 12)" % mx)
print("done")
