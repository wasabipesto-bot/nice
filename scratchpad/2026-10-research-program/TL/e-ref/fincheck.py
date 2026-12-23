# Referee's rigorous re-evaluation of the finite part of the Theorem of TL/EFFECTIVE.md, section 2.6:
#   S = sum_{17 <= d <= 1500} eps_d  at  b = e^54, where (any m >= 1 with s = floor((d-5m)/12) >= 1, any theta in (0,1))
#   eps_d <= sqrt2 * exp(b*Lam(2d/b)) * theta^(-r) * [ (1-theta)^(-m) b^(-m/2) + (1-theta)^(-2m) sqrt19 b^(-s/2) ],  r = d - m.
# Floats are used ONLY to choose (m, theta); every term is then bounded ABOVE in exact integer/rational arithmetic:
#   b^(-1/2) = e^(-27) <= E := ceil(10^40 * (10^15/2718281828459045)^27) / 10^40   (2.718281828459045 < e)
#   sqrt2 <= 1414214/10^6, sqrt19 <= 43589015/10^7, exp(b*Lam(2d/b)) <= 1 + 10^-15
#   (b*Lam(2d/b) <= 4d^2/b <= 9*10^6*e^-54 < 4*10^-17, since Lam(z) <= z^2 for z <= 1/2), theta = 1 - j/10^6 exactly.
# Each term is rounded UP to a multiple of 10^-60; the sum of the rounded terms is an upper bound for S.
# Second part: the geometric tail for d > 1500 (author's choice m = ceil(0.054 d), theta = 0.94), with Decimal
# (prec 50, every operation correctly rounded); the kappas have margins of order 10^-2 against rounding of order 10^-45.
import math, sys
from fractions import Fraction
from decimal import Decimal, getcontext

LB = int(sys.argv[1]) if len(sys.argv) > 1 else 54        # ln b at the worst case (even integer, so b^(-1/2) = e^(-LB/2))
D1 = int(sys.argv[2]) if len(sys.argv) > 2 else 1500
H = LB // 2
SC = 10 ** 60

assert 1414214 ** 2 > 2 * 10 ** 12 and 43589015 ** 2 > 19 * 10 ** 14
N = 2718281828459045
Efr = Fraction(10 ** 15, N) ** H                             # > e^(-H)
E_num = -(-(Efr.numerator * 10 ** 40) // Efr.denominator)    # ceil
E = Fraction(E_num, 10 ** 40)
assert E >= Efr
pref_bound = 4 * D1 * D1 * math.exp(-LB)                      # float only to confirm < 1e-15/2 (exp(x) <= 1+2x for x<1)
assert pref_bound < 5e-16, pref_bound
PRE = Fraction(1414214, 10 ** 6) * (1 + Fraction(1, 10 ** 15))
S19 = Fraction(43589015, 10 ** 7)

def flog_eps(d, m, dl):
    r = d - m; s = (d - 5 * m) // 12
    a = -r * math.log1p(-dl) - m * math.log(dl) - H * m
    b = -r * math.log1p(-dl) - 2 * m * math.log(dl) + 0.5 * math.log(19) - H * s
    hi = max(a, b)
    return hi + math.log(math.exp(a - hi) + math.exp(b - hi)) + 0.5 * math.log(2)

def choose(d):
    best = None
    for m in range(1, (d - 12) // 5 + 1):
        r = d - m; s = (d - 5 * m) // 12
        if s < 1:
            continue
        cands = set()
        for base in (m / (r + m), 2 * m / (r + 2 * m)):
            for f in (0.25, 0.5, 0.7, 0.85, 1.0, 1.2, 1.5, 2.0, 3.0):
                dl = min(0.9, base * f)
                if dl > 1e-6:
                    cands.add(dl)
        for dl in cands:
            v = flog_eps(d, m, dl)
            if best is None or v < best[0]:
                best = (v, m, dl)
    return best

def exact_term(d, m, j):
    # upper bound, as an integer multiple of 1/SC, for eps_d at theta = 1 - j/10^6
    r = d - m; s = (d - 5 * m) // 12
    th_inv_r = Fraction(10 ** (6 * r), (10 ** 6 - j) ** r)
    dl_inv = Fraction(10 ** 6, j)
    t = th_inv_r * (dl_inv ** m * E ** m + dl_inv ** (2 * m) * S19 * E ** s) * PRE
    return -(-(t.numerator * SC) // t.denominator)

total = 0
worst = (0, None)
rows = []
for d in range(17, D1 + 1):
    v, m, dl = choose(d)
    j = max(1, min(10 ** 6 - 1, round(dl * 10 ** 6)))
    t = exact_term(d, m, j)
    total += t
    if t > worst[0]:
        worst = (t, d, m, j)
    if d <= 40 or d % 100 == 0:
        rows.append((d, m, j, t))
for d, m, j, t in rows:
    print("d=%d m=%d theta=1-%d/10^6 eps_d<=%.4e" % (d, m, j, t / SC))
print("ln b = %d: finite part sum_{17<=d<=%d} eps_d <= %.6e (rigorous upper bound, units 1e-60: %d)" % (LB, D1, total / SC, total))
print("largest term: %.4e (ln %.3f) at d=%d m=%d theta=1-%d/10^6" % (worst[0] / SC, math.log(worst[0] / SC), worst[1], worst[2], worst[3]))

# ---- tail d > D1 ----
getcontext().prec = 50
D = Decimal
mu = D("0.054"); th = D("0.94"); Lb = D(LB)
xb = mu + D(3) / (2 * D1)
psib = 1 + xb - xb * xb.ln()
l1th = (1 / th).ln(); l1d = (1 / (1 - th)).ln()
k1 = mu * (Lb / 2 - l1d) - psib - l1th
k2 = (1 - 5 * mu) * Lb / 24 - psib - l1th - 2 * mu * l1d
A1 = D(2).ln() / 2
A2 = D(2).ln() / 2 + D(19).ln() / 2 + 2 * l1d + Lb * 2 / 3
print("tail: psi(xbar)=%s kappa1=%s kappa2=%s" % (str(psib)[:10], str(k1)[:10], str(k2)[:10]))
if k1 > 0 and k2 > 0:
    tail = sum(((A - k * (D1 + 1)).exp() / (1 - (-k).exp())) for A, k in ((A1, k1), (A2, k2)))
    print("tail sum_{d>%d} <= %.6e" % (D1, float(tail)))
    print("TOTAL <= %.6e  (allowance 5e-7: %s)" % (float(total / SC + float(tail)), "OK" if total / SC + float(tail) <= 5e-7 else "FAIL"))
else:
    print("tail: a kappa is <= 0 at this ln b: the tail bound FAILS")
