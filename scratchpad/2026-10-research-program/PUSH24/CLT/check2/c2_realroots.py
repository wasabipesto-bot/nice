#!/usr/bin/env python3
"""Lemma 2 check: A_g(x) = sum_m S(g,m)(b)_m x^m has min(g,b) simple real zeros, 0 and negatives.
Method: exact integer coefficients; sign changes of A_g(-y)/y on a log2-grid (exact rational evaluation
with y = 2^(k/R) replaced by the exact dyadic rational nearest to it -- any grid point is fine, the count of
sign changes of an exact evaluation is a lower bound on the number of negative zeros). If the count equals
deg-1 then all zeros are real and simple.  Then for small b the roots are bisected (Fractions), p_i = 1/(1+r_i),
the Bernoulli convolution 1 + sum xi_i is compared with the exact law S(g,m)(b)_m / b^g."""
import sys, math
from fractions import Fraction as Fr

def coeffs(b, g):
    # S(g,m)(b)_m via the recurrence A_{g+1} = x[(1-x)A' + bA] on coefficients
    A = [0, b]  # g = 1
    for _ in range(g - 1):
        d = len(A) - 1
        # G = (1-x)A' + bA ; coefficient of x^m: (m+1)A[m+1] - m A[m] + b A[m]
        G = [((m + 1) * A[m + 1] if m + 1 <= d else 0) + (b - m) * A[m] for m in range(d + 1)]
        while len(G) > 1 and G[-1] == 0:
            G.pop()
        A = [0] + G
    return A

def stirling_law(b, g):
    S = [1] + [0] * g
    for i in range(1, g + 1):
        S = [0] + [k * S[k] + S[k - 1] for k in range(1, i + 1)] + [0] * (g - i)
    out = []
    ff = 1
    for m in range(0, min(g, b) + 1):
        out.append(S[m] * ff if m <= g else 0)
        ff *= (b - m)
    return out

def evalneg(c, num, den):
    # sign of sum c_m (-num/den)^m * den^deg  (exact)
    d = len(c) - 1
    acc = 0
    for m in range(d, -1, -1):
        acc = acc * (-num) + c[m] * den ** (d - m) if False else acc * (-num) + c[m] * 1
        # Horner with denominator handled by scaling below
    return acc

def sign_at(c, y):  # y Fraction > 0, returns sign of A(-y)/(-y) i.e. of the polynomial c[1:] at -y
    p = c[1:]
    num, den = y.numerator, y.denominator
    d = len(p) - 1
    acc = 0
    for m in range(d, -1, -1):
        acc = acc * (-num) + p[m] * den ** (d - m)
    return (acc > 0) - (acc < 0)

def count_neg_roots(c, R=32, span=None):
    # grid y = 2^(k/R) approximated by Fractions; span chosen from Cauchy bounds
    p = c[1:]
    d = len(p) - 1
    if d == 0:
        return 0, []
    up = 1 + max(abs(Fr(p[m], p[d])) for m in range(d))
    lo = Fr(abs(p[0]), abs(p[0]) + max(abs(x) for x in p[1:]))
    l2 = lambda f: f.numerator.bit_length() - f.denominator.bit_length()
    kmin = (l2(lo) - 2) * R
    kmax = (l2(up) + 2) * R
    pts = []
    for k in range(kmin, kmax + 1):
        e, r = divmod(k, R)
        pts.append(Fr(round(2 ** (r / R) * 2 ** 40), 2 ** 40) * Fr(2) ** e)
    pts = sorted(set(pts))
    signs = [sign_at(c, y) for y in pts]
    brackets = []
    ch = 0
    for i in range(len(pts) - 1):
        if signs[i] != 0 and signs[i + 1] != 0 and signs[i] != signs[i + 1]:
            ch += 1
            brackets.append((pts[i], pts[i + 1]))
    return ch, brackets

def bisect_roots(c, brackets, it=80):
    out = []
    for lo, hi in brackets:
        slo = sign_at(c, lo)
        for _ in range(it):
            mid = (lo + hi) / 2
            mid = Fr(mid.numerator, mid.denominator)
            s = sign_at(c, mid)
            if s == slo:
                lo = mid
            else:
                hi = mid
        out.append(float((lo + hi) / 2))
    return out

ok_all = True
import sys
cases = [tuple(map(int, a.split(','))) for a in sys.argv[1:]] or ([(b, g) for b in (10, 20, 30, 60) for g in (b // 2, b - 1, b, b + 1, 2 * b)] + [(100, 100), (100, 60), (120, 120)])
for (b, g) in cases:
    c = coeffs(b, g)
    d = len(c) - 1
    ch = None
    for R in (16, 128, 1024):
        ch, br = count_neg_roots(c, R)
        if ch == d - 1:
            break
    good = (d == min(g, b)) and ch == d - 1 and c[0] == 0
    ok_all &= good
    line = f"b={b} g={g}: deg={d} (min(g,b)={min(g,b)}), sign changes on (-inf,0) = {ch} (need {d-1}), grid R={R}"
    if good and b <= 60:
        law = stirling_law(b, g)
        assert law == c, "recurrence vs Stirling mismatch"
        roots = bisect_roots(c, br, it=70)
        ps = [1 / (1 + r) for r in roots]
        conv = [0.0, 1.0]  # O = 1 + sum xi
        for p in ps:
            new = [0.0] * (len(conv) + 1)
            for i, v in enumerate(conv):
                new[i] += v * (1 - p)
                new[i + 1] += v * p
            conv = new
        tot = b ** g
        exact = [x / tot for x in law]
        err = max(abs(conv[m] - (exact[m] if m < len(exact) else 0)) for m in range(len(conv)))
        line += f"; Bernoulli convolution vs exact law: max |diff| = {err:.2e}; sum p = {sum(ps):.6f}, " \
                f"E O - 1 = {b*(1-(1-1/b)**g)-1:.6f}; p range [{min(ps):.3g},{max(ps):.3g}]"
        ok_all &= err < 1e-9
    print(line, flush=True)
print("ALL OK" if ok_all else "SOME FAIL")
