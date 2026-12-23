"""Referee checks for EX/Q-ROUTES.md (written independently of EX/q4/budgets.py).

All rates are per L (or per m).  f(x) = sum_j x^j/(j!)^2 = I0(2 sqrt x).
"""
from fractions import Fraction
from math import log, exp, sqrt, lgamma, comb, factorial, cos, sin, pi
import itertools, cmath


def f(x, n=80):
    s, t = 0.0, 1.0
    for j in range(n):
        if j:
            t *= x / (j * j)
        s += t
    return s


def golden_min(h, lo, hi, it=300):
    for _ in range(it):
        a, b = lo + (hi - lo) * 0.382, lo + (hi - lo) * 0.618
        if h(a) < h(b):
            hi = b
        else:
            lo = a
    x = (lo + hi) / 2
    return x, h(x)


def golden_max(h, lo, hi):
    x, v = golden_min(lambda t: -h(t), lo, hi)
    return x, -v


# 1. torus budget kappa_T = min_x [ln f(x) - 0.5 ln(4x)]
g = lambda x: log(f(x)) - 0.5 * log(4 * x)
xs, kT = golden_min(g, 0.05, 3.0)
print("1. kappa_T = %.6f at x* = %.5f" % (kT, xs))
# rigorous upper bound for f(0.647): exact partial sum (30 terms) + tail <= last*r/(1-r)
x = Fraction(647, 1000)
S, t = Fraction(0), Fraction(1)
for j in range(30):
    if j:
        t = t * x / (j * j)
    S += t
r = x / (30 * 30)
fup = S + t * r / (1 - r)
gup = log(float(fup) * (1 + 1e-15)) - 0.5 * log(4 * 0.647)
print("   f(0.647) <= %.12f, g(0.647) <= %.7f  (< 0.0898: %s)" % (float(fup), gup, gup < 0.0898))
# constants in the parity cases: even 2 sqrt(k) = sqrt(2L); odd f(x)*2 sqrt(k) <= f*sqrt(2L)
print("   odd-case constant f(0.647)*sqrt(2) = %.4f (<= 3: %s)" % (float(fup) * sqrt(2), float(fup) * sqrt(2) <= 3))

# 2. finite averaging: for even L, average of rho^L over mu_M^L equals the torus J_L when M > L/2
def mom_torus(L, k):
    # (k!)^2 [x^k] f^L, exact
    co = [Fraction(1, factorial(j) ** 2) for j in range(k + 1)]
    p = [Fraction(1)] + [Fraction(0)] * k
    for _ in range(L):
        q = [Fraction(0)] * (k + 1)
        for i, a in enumerate(p):
            if a:
                for j in range(k + 1 - i):
                    q[i + j] += a * co[j]
        p = q
    return factorial(k) ** 2 * p[k]


def mom_roots(L, k, M):
    roots = [cmath.exp(2j * pi * a / M) for a in range(M)]
    tot = 0.0
    for e in itertools.product(roots, repeat=L):
        tot += abs(sum(e)) ** (2 * k)
    return tot / M ** L


for (L, M) in [(4, 2), (4, 3), (6, 3), (6, 4), (6, 2)]:
    print("2. L=%d M=%d: E_muM |S|^L = %.6f, torus %.6f" % (L, M, mom_roots(L, L // 2, M), float(mom_torus(L, L // 2))))

# sign budget limit: max_a H(a) - ln2 + ln(2a-1) + 1
H = lambda a: -a * log(a) - (1 - a) * log(1 - a)
a2, s2 = golden_max(lambda a: H(a) - log(2) + log(2 * a - 1) + 1, 0.5001, 0.9999)
print("2. sign budget limit = %.5f (alpha = %.4f)" % (s2, a2))


# 3. Cramer rate for the planar unit-step walk, Lambda(s) = ln I0(s) = ln f(s^2/4)
def I(u):
    return golden_max(lambda s: s * u - log(f(s * s / 4, 200)), 0.0, 60.0)[1]


lo, hi = 0.3, 0.99
for _ in range(60):
    mid = (lo + hi) / 2
    if I(mid) < 1:
        lo = mid
    else:
        hi = mid
print("3. I(0.5) = %.4f, u* (I = 1) = %.4f" % (I(0.5), lo))
us, sp = golden_max(lambda u: log(u) - I(u), 0.05, 0.98)
print("   sup_u (ln u - I(u)) = %.5f at u = %.3f; kappa_T - 1 = %.5f; e^(-1-sup) = %.4f" % (sp, us, kT - 1, exp(-1 - sp)))

# 4. inclusion-exclusion rate: max_a H(a) + ln a + 1
a4, s4 = golden_max(lambda a: H(a) + log(a) + 1, 0.01, 0.999)
print("4. IE budget limit = %.5f (alpha = %.4f); ln(e/2) = %.5f" % (s4, a4, log(exp(1) / 2)))

# 5. R5: collision mass int rho^(2L) = (L!)^2 [x^L] f^L / L^(2L) ~ exp(L (c' - 2)), c' = min_x ln f(x) - ln x
xc, cp = golden_min(lambda x: log(f(x)) - log(x), 0.05, 10.0)
print("5. c' = min(ln f - ln x) = %.5f at x = %.4f; collision rate c'-2 = %.5f; kappa needed for T => R5: c'/2 = %.5f"
      % (cp, xc, cp - 2, cp / 2))
for L in [20, 40, 60]:
    m = mom_torus(L, L)
    val = log(m.numerator) - log(m.denominator) - 2 * L * log(L)
    print("   exact L=%d: (1/L) ln int rho^(2L) = %.5f" % (L, val / L))

# 6. constants for T2, (e), Lemma Q => Q_full
HH = H(0.2)
lnPX = 0.2 * log(5) - 0.8
print("6. H(1/5) = %.5f, ln Pr(X)/b = %.5f, 0.2 ln 0.2 = %.5f" % (HH, lnPX, 0.2 * log(0.2)))
lowT = -lnPX + HH - 0.2 * log(0.2) + 0.2
print("   T floor exponent (per b) at delta=0: %.5f; T2 needs K > %.5f" % (lowT, lowT + 1.2 * log(2)))
print("   main term exponent: ln[(L!/b^L) Pr(X)]/b = %.5f" % (0.2 * log(0.2) - 0.2 + lnPX))
print("   original H1, D counted by C(b,L): K > %.5f ; by 2^b: K > %.5f" % (1 + HH + 1.2 * log(2), 1 + 2.2 * log(2)))
print("   H1_X (weight kept), C(b,L): K > %.5f" % (1 + HH + 0.4 * log(2)))
print("   Lemma Q/H1 => Q_full (2^(b-L) expansion): K > %.5f" % (lowT + 0.8 * log(2)))
# R5 statement as written vs needed, ratio per b: ln[(L/b)^L C(b,L)]/b
print("   R5 written threshold / needed threshold = exp(%.5f b)" % (0.2 * log(0.2) + HH))
