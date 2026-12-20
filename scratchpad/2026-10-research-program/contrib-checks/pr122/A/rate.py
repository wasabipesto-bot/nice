"""PR 122 referee A: own checks (standard library only). Run on eventeo, not ivory.

1. Exponent bookkeeping of the parameter choice and the optimisation of p, exactly in (b, t, l) exponents.
2. The actual sizes U, k, d at the two scales from the formulas of #120 (to test (2) of PR 122, d_L in particular).
3. The interior-product cap U^2 t <= c_K b^(1-2 delta)/160 at the PR's p_H: how large l must be.
4. Occupancy mean expansion and variance per part (model), and the conditional variance after balancing.
"""
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
import math

getcontext().prec = 60

# ---------------------------------------------------------------- 1. exponents
# A monomial b^x t^y l^z is a tuple (x, y, z) of Fractions; order = lexicographic (b first) for large b.
def mul(*ms):
    return tuple(sum((m[i] for m in ms), Fr(0)) for i in range(3))
def pw(m, e):
    return tuple(Fr(e) * c for c in m)
ONE = (Fr(0), Fr(0), Fr(0))
B, T, L = (Fr(1), Fr(0), Fr(0)), (Fr(0), Fr(1), Fr(0)), (Fr(0), Fr(0), Fr(1))

def terms(p, delta):
    """Error terms (divided by nothing: already on the CDF scale) for trim parameter p at scale H."""
    U = mul(p, T, pw(L, -1))                  # U ~ k ~ 64 p t / l
    d = mul(U, T)                             # d ~ 64 U log2 b
    out = {}
    out['p^-1/2 (smoothing, sec 4)'] = pw(p, Fr(-1, 2))
    out['sqrt(t d_H)/sqrt b (sec 5 increment)'] = mul(pw(mul(T, d), Fr(1, 2)), pw(B, Fr(-1, 2)))
    out['r/sqrt b (beta, parts)'] = mul(pw(B, delta), pw(B, Fr(-1, 2)))
    out['d^2/(m_* sqrt b) (beta, edges)'] = mul(pw(d, 2), pw(B, -(1 - delta)), pw(B, Fr(-1, 2)))
    out['d/b (zeta)'] = mul(d, pw(B, -1))
    out['d_L/sqrt b = t^3/(l sqrt b)'] = mul(pw(T, 3), pw(L, -1), pw(B, Fr(-1, 2)))
    cap = mul(pw(U, 2), T, pw(B, -(1 - 2 * delta)))   # must be o(1): U^2 t = o(b^(1-2delta))
    return out, cap

def show(m):
    return "b^(%s) t^(%s) l^(%s)" % m

for delta in (Fr(0), Fr(1, 100), Fr(1, 40), Fr(49, 1000)):
    print("== delta =", delta)
    # PR choice: p_H = b^(1/2-delta) l^(1/2) t^(-3/2)
    pH = mul(pw(B, Fr(1, 2) - delta), pw(L, Fr(1, 2)), pw(T, Fr(-3, 2)))
    out, cap = terms(pH, delta)
    worst = max(out.values())
    for k, v in out.items():
        print("  PR p_H:", k.ljust(40), show(v), "<- max" if v == worst else "")
    print("  PR p_H: U^2 t / b^(1-2delta) =", show(cap), "(need exponent < 0 lexicographically)")
    # optimisation over p = b^(1/2 - delta + x) t^y l^z on a rational grid, subject to cap <= O(1)
    best = None
    grid = [Fr(i, 8) for i in range(-16, 17)]
    for x in [Fr(i, 400) for i in range(-60, 61)]:
        for y in grid:
            for z in grid:
                p = mul(pw(B, Fr(1, 2) - delta + x), pw(T, y), pw(L, z))
                o, c = terms(p, delta)
                if c > ONE:
                    continue
                w = max(o.values())
                if best is None or w < best[0]:
                    best = (w, p, c)
    print("  optimum p =", show(best[1]), " rate", show(best[0]), " cap", show(best[2]))
    print("  claimed rate        b^(%s) t^(3/4) l^(-1/4)" % (Fr(-1, 4) + delta / 2))

# ---------------------------------------------------------------- 2. sizes at the two scales
print("\n== actual U, k, d from #120's formulas (m = 45 kept fixed; omega from gamma just below 1/kappa)")
m = 45
c0 = Fr(9, m)
kappa = 20 + 5 * c0
for delta, gamma in ((Fr(0), Fr(47, 1000)), (Fr(1, 40), Fr(47, 1000))):
    omega = 1 - kappa * gamma
    for tt in (Decimal(10) ** 6, Decimal(10) ** 15, Decimal(10) ** 30):
        t = tt
        l = t.ln()
        B2 = t / Decimal(2).ln()
        for name, p in (("L", 2 * int(math.ceil(t))),
                        ):
            if p is None:
                lnb = t
                val = ((Decimal(1) / 2 - Decimal(delta.numerator) / delta.denominator) * lnb).exp() \
                      * l.sqrt() / t ** Decimal("1.5")
                p = int(val)
                p -= p % 2
                if p <= 0:
                    print("  t=%.0e scale H: p_H <= 0" % t)
                    continue
            A = 16 * p
            k = math.ceil(Decimal(64 * p) * t / l)
            U = max(math.ceil(Decimal(2 ** (m + 5)) * (Decimal(m) / 45) ** 2),
                    math.ceil(Decimal(A + k + 6) / Decimal(omega.numerator) * omega.denominator))
            D = math.ceil(16 * U * B2)
            d = 4 * D
            if name == "L":
                print("  delta=%s t=%.0e L: p=%d k=%d U=%.3e d=%.3e  d*l/t^3=%.3f d*l/t^2=%.3e" %
                      (delta, t, p, k, U, d, Decimal(d) * l / t ** 3, Decimal(d) * l / t ** 2))
            else:
                print("  delta=%s t=%.0e H: log10 p=%.2f U=%.3e d/(b^(1/2-delta) sqrt(t/l))=%.3f" %
                      (delta, t, math.log10(p), U,
                       Decimal(d) / (((Decimal(1) / 2 - Decimal(delta.numerator) / delta.denominator) * t).exp()
                                     * (t / l).sqrt())))

# ---------------------------------------------------------------- 3. the cap at the PR's p_H
print("\n== interior products: need exp(-c_K b^(1-2delta)/(40U)) <= b^(-4U), i.e. 160 U^2 t <= c_K b^(1-2delta)")
print("   with c_K = 1/(2304 K^2) (pair-gap constant of #120 sec 3 with N >= b^(1-delta)/(2K), half weight)")
for K in (1, 4):
    for omega in (Fr(13, 1000), Fr(1, 2)):
        cK = Fr(1, 2304 * K * K)
        # U ~ 64 p t /(l omega), p = b^(1/2-delta) l^(1/2) t^(-3/2)  =>  U^2 t = 4096 b^(1-2delta) / (l omega^2)
        need_l = 160 * 4096 / (omega * omega) / cK
        print("   K=%d omega=%s: need ln ln b >= %.3e" % (K, omega, float(need_l)))

# ---------------------------------------------------------------- 4. occupancy, per part
print("\n== mean: |m(1-(1-1/m)^(m-h)) - (a m - h/e)| / (1 + h^2/m), sup over m, h <= m/2")
e = Decimal(1).exp()
a = 1 - 1 / e
v = 1 / e - 2 / e ** 2
worst = Decimal(0)
for mm in (10 ** 3, 10 ** 4, 10 ** 5, 10 ** 6):
    M = Decimal(mm)
    for h in sorted(set([0, 1, 2, 5, 10, int(mm ** .5), mm // 10, mm // 4, mm // 2])):
        mean = M * (1 - (1 - 1 / M) ** (mm - h))
        r = abs(mean - (a * M - Decimal(h) / e)) / (1 + Decimal(h) ** 2 / M)
        worst = max(worst, r)
print("   sup ratio = %.4f" % worst)

def var(mm, n):
    """Exact variance of the occupied count, n draws on mm labels (CLT Lemma 3(a))."""
    M = Decimal(mm)
    x = (1 - 1 / M) ** n
    y = (1 - 2 / M) ** n
    return M * (M - 1) * y + M * x - M * M * x * x

print("== variance: |f(m-h) - v m| <= 0.7 + 4.03 h ?")
worst = Decimal(0)
for mm in (10 ** 3, 10 ** 4, 10 ** 5):
    for h in (0, 1, 10, mm // 10, mm // 2):
        dv = abs(var(mm, mm - h) - v * mm)
        worst = max(worst, dv / (Decimal("0.7") + Decimal("4.03") * h))
print("   sup ratio = %.4f (must be <= 1)" % worst)

print("== conditional variance after balancing vs unconditional, b = 10^6 split into r equal parts")
bb = 10 ** 6
unc = var(bb, bb)
for r in (1, 10, 100, 1000):
    mi = bb // r
    cond = r * var(mi, mi)
    print("   r=%5d  sum_i Var(part) - v b = %+.4f   Var(unconditional) - v b = %+.4f" %
          (r, cond - v * bb, unc - v * bb))

print("== Bonferroni truncation: k log(k/(e p)) >= 32 p t with k = ceil(64 p t / l): log(64 t/(e l)) >= l/2 ?")
for tt in (5, 10, 100, 10 ** 4, 10 ** 8):
    t = Decimal(tt); l = t.ln()
    print("   t=%g: log(64t/(el)) = %.3f, l/2 = %.3f" % (tt, (64 * t / (e * l)).ln(), l / 2))
