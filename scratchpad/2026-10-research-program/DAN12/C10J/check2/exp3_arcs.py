# Exp 3: Lemma 5.1' (arc mass with g_j) by brute force.
# A(w,Q,V) = {h in [0,b^w): ||h/b^w - r|| <= V b^-w, r rational with denominator <= Q}
# p = ceil(log_b(2Q^2)), s = ceil(log_b(2V+1)).
# (b): sum_{h in A} Gamma(h) <= 4 G_j^{p+s};  (a) if p+s <= w: sum_{h in A} omega(h) <= 4 G_j^{p+s} for the
# maximal omega = prefix(p) * suffix(s) product; and "<= 4 strings (a_1..a_{w-s}) per prefix".
# Falsifier: any violation.
from fractions import Fraction
from math import gcd
def ceil_log(b, x):  # least integer p >= 0 with b^p >= x (x rational/int)
    p = 0
    while b ** p < x: p += 1
    return p
def g(b, m, a):
    mn = min(a, b - 1 - a)
    return Fraction(1) if mn == 0 else min(Fraction(1), Fraction(m, 2 * mn))
def digits_frac(b, w, h):  # a_1..a_w, a_1 most significant
    ds = []
    for _ in range(w):
        ds.append(h % b); h //= b
    return ds[::-1]
lines = []
nviol = 0
cases = 0
for b in (8, 16):
    for m in (2, 4):
        Gj = sum(g(b, m, a) for a in range(b))
        for w in (1, 2, 3, 4):
            N = b ** w
            gam = {}
            for Q in (1, 2, 3, 5):
                for V in (Fraction(0), Fraction(1, 2), Fraction(1), Fraction(3), Fraction(7), Fraction(20)):
                    # build A
                    A = set()
                    for q in range(1, Q + 1):
                        for a in range(q):
                            if gcd(a, q) != 1: continue
                            c = Fraction(a * N, q)
                            lo = c - V; hi = c + V
                            import math
                            h = math.ceil(lo)
                            while h <= hi:
                                A.add(h % N); h += 1
                    p = ceil_log(b, 2 * Q * Q); s = ceil_log(b, 2 * V + 1)
                    bound = 4 * Gj ** (p + s)
                    tot = Fraction(0)
                    for h in A:
                        ds = digits_frac(b, w, h)
                        G = Fraction(1)
                        for a in ds: G *= g(b, m, a)
                        tot += G
                    cases += 1
                    if tot > bound:
                        nviol += 1; lines.append('VIOL(b) b=%d m=%d w=%d Q=%d V=%s sum=%s bound=%s' % (b, m, w, Q, V, float(tot), float(bound)))
                    rec = 'b=%2d m=%d w=%d Q=%d V=%-4s p=%d s=%d |A|=%5d sumGamma=%9.3f 4G^(p+s)=%12.3f' % (b, m, w, Q, V, p, s, len(A), float(tot), float(bound))
                    if p + s <= w:
                        tot2 = Fraction(0); pref = {}
                        for h in A:
                            ds = digits_frac(b, w, h)
                            om = Fraction(1)
                            for a in ds[:p]: om *= g(b, m, a)
                            for a in ds[w - s:]: om *= g(b, m, a)
                            tot2 += om
                            pref.setdefault(tuple(ds[:p]), set()).add(tuple(ds[:w - s]))
                        mx = max((len(v) for v in pref.values()), default=0)
                        if tot2 > bound or mx > 4:
                            nviol += 1; lines.append('VIOL(a) ' + rec + ' sum_omega=%s maxstrings=%d' % (float(tot2), mx))
                        rec += '  (a): sum_omega=%9.3f max strings/prefix=%d' % (float(tot2), mx)
                    lines.append(rec)
lines.append('cases=%d violations=%d' % (cases, nviol))
print('\n'.join(lines))
