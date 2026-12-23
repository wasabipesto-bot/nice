"""Q4 budget constants (exact arithmetic where it matters).

(1) torus budget: g(x) = ln f(x) - 0.5 ln(4x), f(x) = sum_j x^j/(j!)^2 = I0(2 sqrt x);
    kappa_T = min_x g(x); rigorous upper bound by evaluating f at x = 0.647 with a tail bound.
(2) check of the exact identity E|S_L|^{2k} = (k!)^2 [x^k] f(x)^L at small L by brute force.
(3) exact ratio J_L * L^L / L! for even L up to 400 (J_L = int |mean e(psi_a)|^L), to see the rate.
(4) sign budget kappa_2: E|sum of L Rademacher|^L / L! rate.
(5) Cramer rate I(u) = sup_s (s u - ln I0(s)) for the planar unit-step walk; u* with I(u*) = 1.
(6) inclusion-exclusion budget: ln(sum_t C(L,t)(1-t/L)^L / (L!/L^L)) / L.
"""
from fractions import Fraction
from math import lgamma, log, exp, comb, factorial
import itertools, cmath, random

def f_float(x, terms=60):
    s, t = 0.0, 1.0
    for j in range(terms):
        if j > 0:
            t *= x / (j * j)
        s += t
    return s

def g(x):
    return log(f_float(x)) - 0.5 * log(4 * x)

# (1) minimise g
lo, hi = 0.3, 1.0
for _ in range(200):
    m1, m2 = lo + (hi - lo) / 3, hi - (hi - lo) / 3
    if g(m1) < g(m2):
        hi = m2
    else:
        lo = m1
xs = (lo + hi) / 2
print("(1) argmin x* = %.6f, kappa_T = min g = %.6f" % (xs, g(xs)))
# rigorous upper bound at x = 647/1000 using exact rationals, 40 terms + geometric tail
x = Fraction(647, 1000)
S, t = Fraction(0), Fraction(1)
for j in range(40):
    if j > 0:
        t = t * x / (j * j)
    S += t
# tail: term_{j+1}/term_j = x/(j+1)^2 <= x/1681 for j >= 40; bound tail by t * r/(1-r)
r = x / 1681
tail = t * r / (1 - r)
fup = S + tail
print("    f(0.647) in [%.12f, %.12f]" % (float(S), float(fup)))
print("    g(0.647) <= %.6f (upper bound used in the proof: 0.0898)" % (log(float(fup)) - 0.5 * log(4 * 0.647)))

# (2) identity check by brute force over psi in a fine grid is not exact; instead check combinatorially:
# E|S|^{2k} = sum over k-multisets... compare with enumeration of words.
def moment_words(L, k):
    # E[S^k conj(S)^k] = #{(i_1..i_k, j_1..j_k) in [L]^{2k}: multiset(i) = multiset(j)} / L^{0} ... count pairs
    from collections import Counter
    cnt = Counter()
    for w in itertools.product(range(L), repeat=k):
        cnt[tuple(sorted(w))] += 1
    return sum(v * v for v in cnt.values())

def moment_formula(L, k):
    # (k!)^2 [x^k] f(x)^L with f = sum x^j/(j!)^2, exact rationals
    poly = [Fraction(1)]
    fco = [Fraction(1, factorial(j) ** 2) for j in range(k + 1)]
    for _ in range(L):
        new = [Fraction(0)] * (k + 1)
        for i, a in enumerate(poly):
            for j, c in enumerate(fco):
                if i + j <= k:
                    new[i + j] += a * c
        poly = new
    return factorial(k) ** 2 * poly[k]

for (L, k) in [(3, 2), (4, 2), (4, 3), (5, 3), (6, 3)]:
    a, b = moment_words(L, k), moment_formula(L, k)
    print("(2) L=%d k=%d words=%d formula=%s %s" % (L, k, a, b, "OK" if a == b else "MISMATCH"))

# (3) exact J_L L^L / L! for even L
print("(3) even L: (1/L) ln( E|S_L|^L / L! ) and the proved bound 2 sqrt(k) e^{0.0898 L}")
for L in [20, 50, 100, 200, 400]:
    k = L // 2
    m = moment_formula(L, k)  # E|S_L|^L
    val = log(m.numerator) - log(m.denominator) - lgamma(L + 1)
    bound = log(2 * k ** 0.5) + 0.0898 * L
    print("    L=%4d  rate=%.5f  ln-ratio=%.3f  ln-bound=%.3f  %s" % (L, val / L, val, bound, "ok" if val <= bound else "VIOLATED"))

# (4) sign budget: E|sum eps|^L / L!
print("(4) sign budget (1/L) ln(E|R_L|^L / L!)")
for L in [50, 100, 200, 400, 800]:
    s = sum(comb(L, j) * abs(2 * j - L) ** L for j in range(L + 1))
    val = log(s) - L * log(2) - lgamma(L + 1)
    print("    L=%4d  rate=%.5f" % (L, val / L))

# (5) Cramer rate for the planar unit walk: Lambda(s) = ln I0(s)
def I0(s, terms=200):
    tot, t = 0.0, 1.0
    for j in range(terms):
        if j > 0:
            t *= (s * s / 4) / (j * j)
        tot += t
    return tot

def I1(s, terms=200):
    tot, t = 0.0, s / 2
    for j in range(terms):
        if j > 0:
            t *= (s * s / 4) / (j * (j + 1))
        tot += t
    return tot

def rate(u):
    # solve I1(s)/I0(s) = u by bisection
    lo, hi = 0.0, 200.0
    for _ in range(200):
        mid = (lo + hi) / 2
        if I1(mid) / I0(mid) < u:
            lo = mid
        else:
            hi = mid
    s = (lo + hi) / 2
    return s * u - log(I0(s))

lo, hi = 0.01, 0.99
for _ in range(100):
    mid = (lo + hi) / 2
    if rate(mid) < 1:
        lo = mid
    else:
        hi = mid
print("(5) I(u) for the planar walk: I(0.5)=%.4f I(0.7)=%.4f; u* with I(u*)=1: %.4f" % (rate(0.5), rate(0.7), (lo + hi) / 2))
best = max((log(u) - rate(u), u) for u in [i / 1000 for i in range(5, 995)])
print("    sup_u (ln u - I(u)) = %.4f at u = %.3f  (=> gamma threshold e^{-1-sup} = %.4f)" % (best[0], best[1], exp(-1 - best[0])))

# (6) inclusion-exclusion budget
print("(6) IE budget (1/L) ln( sum_t C(L,t)(1-t/L)^L / (L!/L^L) )")
for L in [100, 400, 1600]:
    terms = [lgamma(L + 1) - lgamma(t + 1) - lgamma(L - t + 1) + (L * log((L - t) / L) if t < L else -1e18) for t in range(L + 1)]
    mx = max(terms)
    s = mx + log(sum(exp(v - mx) for v in terms))
    val = s - (lgamma(L + 1) - L * log(L))
    print("    L=%5d  rate=%.5f" % (L, val / L))

# Ryser single-mask ratio (t/m)^m * m^m / m!  at t = m/2
for m in [100, 1000]:
    print("(7) m=%d: ln[(m/2)^m / m!] / m = %.4f (ln(e/2) = %.4f)" % (m, (m * log(m / 2) - lgamma(m + 1)) / m, log(exp(1) / 2)))

# entropy constants
H = -0.2 * log(0.2) - 0.8 * log(0.8)
print("(8) H(1/5) = %.5f ; 0.2 ln5 - 0.8 = %.5f ; 0.2 ln 5 = %.5f ; 0.2 ln 2 = %.5f" % (H, 0.2 * log(5) - 0.8, 0.2 * log(5), 0.2 * log(2)))
