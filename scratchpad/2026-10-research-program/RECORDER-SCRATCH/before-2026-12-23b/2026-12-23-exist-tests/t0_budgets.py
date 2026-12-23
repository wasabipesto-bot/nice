"""Check the director's note (i): cancellation budgets of three exact single-digit-product formulas for the
bijection indicator on D^L. For each formula, ratio = (sum over terms of |model main term|) / (true value L!/L^L),
both relative to p^L. Exact at finite L, plus the asymptotic rate (1/L) ln ratio by a large-deviation sup."""
import math
from fractions import Fraction

def lfact(n): return math.lgamma(n + 1)

def ryser(L):
    # sum_s C(L,s) (s/L)^L  vs  L!/L^L
    tot = sum(math.comb(L, s) * Fraction(s, L) ** L for s in range(1, L + 1))
    return math.log(tot) - (lfact(L) - L * math.log(L))

def glynn(L):
    # E|sum of L Rademacher|^L / L!
    tot = sum(math.comb(L, k) * abs(L - 2 * k) ** L for k in range(L + 1))
    return math.log(tot) - L * math.log(2) - lfact(L)

def torus(L):
    # E|sum of L uniform unit phases|^L / L!, L even: (m!)^2 [x^m] (sum x^k/k!^2)^L, m = L/2
    m = L // 2
    base = [Fraction(1, math.factorial(k) ** 2) for k in range(m + 1)]
    def mul(a, b):
        c = [Fraction(0)] * (m + 1)
        for i, ai in enumerate(a):
            if ai:
                for j in range(m + 1 - i):
                    c[i + j] += ai * b[j]
        return c
    res = [Fraction(1)] + [Fraction(0)] * m; p = base; e = L
    while e:
        if e & 1: res = mul(res, p)
        e >>= 1
        if e: p = mul(p, p)
    val = res[m] * math.factorial(m) ** 2
    return math.log(val.numerator) - math.log(val.denominator) - lfact(L)

def sup(f, lo, hi, it=200):
    for _ in range(it):  # golden-section on a unimodal function
        a = lo + (hi - lo) * 0.382; b = lo + (hi - lo) * 0.618
        if f(a) < f(b): lo = a
        else: hi = b
    return f((lo + hi) / 2), (lo + hi) / 2

def H(x): return -x * math.log(x) - (1 - x) * math.log(1 - x)

def legendre(logmgf, t):
    return sup(lambda lam: lam * t - logmgf(lam), 0.0, 60.0)[0]

def logI0(x):  # ln of modified Bessel I_0, series in log space
    s = 0.0; term = 1.0; k = 0; tot = 0.0
    terms = [2 * k * math.log(x / 2) - 2 * lfact(k) for k in range(400)]
    mx = max(terms); return mx + math.log(sum(math.exp(t - mx) for t in terms))

asym = {
  'ryser': sup(lambda x: H(x) + math.log(x) + 1, 1e-9, 1 - 1e-9),
  'glynn': sup(lambda t: math.log(t) + 1 - legendre(lambda l: math.log(math.cosh(l)), t), 1e-6, 1 - 1e-6),
  'torus': sup(lambda t: math.log(t) + 1 - legendre(logI0, t), 1e-6, 1 - 1e-6),
}
print("asymptotic rate c (ratio = e^(cL)), argmax:")
for k, (v, x) in asym.items(): print(f"  {k}: c = {v:.4f} at {x:.4f}")
print("exact (1/L) ln ratio:")
print("   L    ryser    glynn    torus")
for L in (20, 40, 80, 120, 160, 240):
    print(f"{L:4d}  {ryser(L)/L:.4f}  {glynn(L)/L:.4f}  {torus(L)/L:.4f}")
