"""PR 70 referee A: independent rigorous ledger at m = 10^16 (own code; standard library only).

All series: partial sums of N terms computed in integer fixed point with every rounding directed upward
(sine table entries are upper bounds of |sin|, with an explicit slack that dominates the table error), plus the
rigorous tails of XII15 s.5.  Left sides are exact rationals with pi bounded by Machin series.
"""
from fractions import Fraction as F
from math import isqrt, gcd
import sys, time

M = 10**16
N = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
t0 = time.time()

# ---- pi bounds (Machin: pi = 16 atan(1/5) - 4 atan(1/239); alternating partial sums bracket atan)
def atan_partial(n, k):
    return sum(F((-1) ** i, (2 * i + 1) * n ** (2 * i + 1)) for i in range(k + 1))
K = 40
a5_hi, a5_lo = atan_partial(5, 2 * K), atan_partial(5, 2 * K + 1)
a239_hi, a239_lo = atan_partial(239, 2 * K), atan_partial(239, 2 * K + 1)
PI_HI_exact = 16 * a5_hi - 4 * a239_lo
PI_LO_exact = 16 * a5_lo - 4 * a239_hi
SCL = 10 ** 40
PI_HI = F(-((-PI_HI_exact.numerator * SCL) // PI_HI_exact.denominator), SCL)
PI_LO = F((PI_LO_exact.numerator * SCL) // PI_LO_exact.denominator, SCL)
assert PI_LO < PI_HI and PI_HI - PI_LO < F(1, 10 ** 38)
print("pi in [%s, %s]" % (float(PI_LO), float(PI_HI)))

# ---- sine table |sin(pi k / D)|, k = 0..D/2, by fixed-point rotation (scale 2^160)
D = 10 ** 6
SB = 160
ONE = 1 << SB
# theta = pi/D; cos, sin by Taylor in Fractions (pi midpoint), then fixed point
pim = (PI_LO + PI_HI) / 2
th = pim / D
def taylor_sin(x, terms=12):
    s, t = F(0), x
    for i in range(terms):
        s += t
        t = -t * x * x / ((2 * i + 2) * (2 * i + 3))
    return s
def taylor_cos(x, terms=12):
    s, t = F(0), F(1)
    for i in range(terms):
        s += t
        t = -t * x * x / ((2 * i + 1) * (2 * i + 2))
    return s
cw = (taylor_cos(th) * ONE).__floor__()
sw = (taylor_sin(th) * ONE).__floor__()
c, s = ONE, 0
H2 = D // 2
SS = 64  # table scale 2^64
tab = [0] * (H2 + 1)
for k in range(H2 + 1):
    # value |sin(pi k/D)| ~ s/ONE; error analysis: per step rounding <= 2 units of 2^-160, angle error per step
    # <= 1e-44 (pi known to 1e-38, divided by 1e6) and Taylor truncation < 1e-80: after <= 5e5 steps total error
    # < 1e-37 << 2^-64.  Entry = ceil(|s| * 2^64 / ONE) + 2 (two units of 2^-64 ~ 1.1e-19 slack).
    v = abs(s)
    tab[k] = ((v << SS) + ONE - 1) // ONE + 2
    c, s = (c * cw - s * sw) >> SB, (s * cw + c * sw) >> SB
# end checks: sin(pi/2) = 1, and sanity vs float
assert abs(tab[H2] - (1 << SS)) <= 3, tab[H2] - (1 << SS)
import math
for k in (1, 12345, 250000, 333333, 499999):
    assert abs(tab[k] / 2 ** SS - math.sin(math.pi * k / D)) < 1e-12
print("sine table built %.1fs" % (time.time() - t0))

def sinU(num, n):
    """upper bound (scale 2^64) for |sin(pi * num * n / D)|, num integer"""
    k = (num * n) % D
    if k > H2:
        k = D - k
    return tab[k]

SQ = 1 << 40
sqrtU = [isqrt(n * SQ * SQ) + 1 for n in range(N + 1)]  # >= sqrt(n)*SQ
EXTRA = 1 << 30

def dec(x):
    x = F(x)
    assert (x * D).denominator == 1, x
    return int(x * D)

norm_cache = {}
def norms(a, b):
    """upper bounds for S0(a,b) and S_1/2(a,b) of the trapezoid U_{a,b} (integral a, width b)."""
    a, b = F(a), F(b)
    key = (a, b)
    if key in norm_cache:
        return norm_cache[key]
    assert 0 < b <= a and a + b < 1
    A, B = dec(a), dec(b)
    acc0 = acc1 = 0
    for n in range(1, N + 1):
        val = sinU(A, n) * sinU(B, n)  # scale 2^128
        n2 = n * n
        acc0 += -(-(val * EXTRA) // n2)
        acc1 += -(-(val * EXTRA * sqrtU[n]) // (n2 * SQ))
    den = F(1, (1 << (2 * SS)) * EXTRA) / (PI_LO ** 2 * b)
    S0 = 2 * acc0 * den + 2 / (PI_LO ** 2 * b * N)
    sqN = isqrt(N)  # sqrt(N) >= isqrt(N)
    S1 = 2 * acc1 * den + 4 / (PI_LO ** 2 * b * sqN)
    norm_cache[key] = (S0, S1)
    return S0, S1

def coefs_upper(a, b, J):
    """list of upper bounds (Fractions not used: integer scale 2^128 * EXTRA / pi^2 b j^2 separately)"""
    A, B = dec(a), dec(b)
    return [0] + [sinU(A, j) * sinU(B, j) for j in range(1, J + 1)]

def B01(w, h, p, c):
    u, H = norms(w, h)
    v, Kk = norms(p, c)
    B0 = (w + u) * (1 - p + v)
    B1 = H * (1 - p + v) + (w + u) * Kk
    return B0, B1, u, H, v, Kk

def fourth_root_up(x):
    """upper bound for x^(1/4) for positive Fraction x, as Fraction (scale 1e30)"""
    S = 10 ** 30
    # y = ceil(x^(1/4) * S): find via isqrt twice on integers
    t = x * S ** 4
    n = -(-t.numerator // t.denominator)
    r = isqrt(isqrt(n)) + 2
    while (r - 1) ** 4 >= n:
        r -= 1
    while r ** 4 < n:
        r += 1
    return F(r, S)

def sqrt_up(x):
    S = 10 ** 30
    t = F(x) * S * S
    n = -(-t.numerator // t.denominator)
    r = isqrt(n)
    if r * r < n:
        r += 1
    return F(r, S)

def sqrt_lo(x):
    S = 10 ** 30
    t = F(x) * S * S
    n = t.numerator // t.denominator
    return F(isqrt(n), S)

m4 = fourth_root_up(F(1, M))  # = 1e-4 exactly
sqm = sqrt_up(M)
print("m^-1/4 <=", float(m4))

out = []
def report(label, left, right):
    ok = left > right
    out.append((label, left, right, ok))
    print("%-28s left >= %.7f  right <= %.7f  margin %.7f  ratio %.4f  %s" % (
        label, float(left), float(right), float(left - right), float(right / left), "OK" if ok else "FAIL"))
    sys.stdout.flush()

# =============== Section 2: unit first pass ===============
a0 = F("0.035"); Q1 = 60; kap = 300
w, h, p, c = map(F, (".083999", ".016", ".047001", ".012"))
iota = F(1, 10) - F(5, M)
assert h <= w and c <= p and w + h < iota  # U support inside the address arc
assert p - c >= a0 + F(2, M)  # plateau of P covers |t|/2 + 1/b with |t| < a0
Tmin = F(M, 20) - 3  # T = floor((E-5)/2) >= m/20 - 3
e1 = F(M) / (kap * Tmin)
lam = a0 - PI_HI ** 2 / 6 * a0 * e1 ** 2 - F(1, 3 * a0 * Q1 ** 2) * (1 + PI_HI ** 2 / 4 * e1 ** 2)
left1 = (w - p) * lam
B0, B1, u, H, v, Kk = B01(w, h, p, c)
print("L1 norms: w+u=%.6f H=%.6f 1-p+v=%.6f K=%.6f B0=%.6f B1=%.6f" % tuple(map(float, (w + u, H, 1 - p + v, Kk, B0, B1))))
L = 256
cube = 215443
assert cube ** 3 <= M
sqL = 16
err2 = ((1 - p) * H / sqm
        + sqL * F(1, cube) * (w + u) * v
        + 4 * m4 * (H * (p + 2 / (PI_LO ** 2 * c * L ** 2)) + (w + u) * (sqrt_up(p / PI_LO) + 3 / (PI_LO ** 2 * c * sqrt_lo(L) ** 3)))
        + sqm / Tmin * B0)
print("  lambda = %.8f  (w-p)lambda = %.8f" % (float(lam), float(left1)))
print("  parts: axis %.3e ordinary %.3e exceptional %.3e sqrt(m)/T %.3e" % (
    float((1 - p) * H / sqm), float(sqL * F(1, cube) * (w + u) * v),
    float(4 * m4 * (H * (p + 2 / (PI_LO ** 2 * c * L ** 2)) + (w + u) * (sqrt_up(p / PI_LO) + 3 / (PI_LO ** 2 * c * sqrt_lo(L) ** 3)))),
    float(sqm / Tmin * B0)))
report("unit pass1 (2)", left1, err2)
err1 = m4 * B1 + sqm / Tmin * B0
report("unit pass1 with old (1)", left1, err1)
# exceptional part: check the inequality sqrt(l)|P^(l)| <= sqrt(p/pi) used for j = 0 is the max of sqrt(l) min(p, 1/(pi l))
# (analytic; noted in report)

# =============== Section 3: second pass rows ===============
def Dbar(Qlo, tlo, thi, rho, nu):
    a1 = F(1, 10) - 2 * rho - F(9, M)
    return max(F(0), 1 - a1 * tlo) / (2 * Qlo) + F(thi, 2 * M) + nu

def row(label, Qlo, Qhi, tlo, thi, W, Hh, P, C, rho, nu, kind="projection"):
    w, h, p, c, rho, nu = map(F, (W, Hh, P, C, rho, nu))
    assert h <= w and c <= p and p + c < 1, label
    assert w + h < iota, label
    Db = Dbar(Qlo, tlo, thi, rho, nu)
    assert Db < 1
    plateau_ok = p - c >= Db + F(2, M)
    T = M * min(rho / Qhi, nu / thi) - 1
    assert T >= 1
    B0, B1, u, H, v, Kk = B01(w, h, p, c)
    err = sqrt_up(Qhi) * m4 * B1 + sqm / T * B0
    print("  %s: Dbar=%.6f plateau p-c=%.6f %s  B0=%.4f B1=%.4f" % (label, float(Db), float(p - c),
          "ok" if plateau_ok else "PLATEAU FAILS", float(B0), float(B1)))
    if kind == "projection":
        report(label, w - p, err)
    elif kind == "slope":
        report(label, w - p * (w + h + F(1, 4)), err)
    else:
        report(label + " mu", w * (1 - p), err)
    return w, h, p, c, err, plateau_ok

row("Q16-60 t1-300", 16, 60, 1, 300, ".075", ".024", ".052", ".019", ".003", ".004")
row("Q8-15 t1-300", 8, 15, 1, 300, ".090", ".0099", ".070", ".009", ".001", ".003")
row("Q1-7 t10-300", 1, 7, 10, 300, ".079", ".020", ".048", ".020", ".001", ".003")
row("Q=t=4", 4, 4, 4, 4, ".094", ".0059", ".082", ".0054", ".0005", ".0008")
row("Q=t=5..7", 5, 7, 5, 7, ".089", ".010", ".066", ".011", ".001", ".002")
# the diagonal row as stated covers Q in 5..7 and t in 5..7 (the rectangle); check also each Q = t singly is covered
w_, h_, p_, c_, errbox, okbox = row("box Q1-7 t1-9 (L3)", 1, 7, 1, 9, ".088", ".011", ".5", ".04", ".0005", ".002", "line")
mu = w_ * (1 - p_) - errbox
print("  mu >= %.6f ; .5294/mu = %.4f" % (float(mu), float(F("0.5294") / mu)))
assert mu > F("0.03") and F("0.5294") / mu < 18
# 2 zeta(3/2)/pi^2 < .5294 (midpoint-convexity tail: sum_{n>K} n^-3/2 <= 2/sqrt(K+1/2))
Kz = 200000
SZ = 1 << 64
accz = 0
for n in range(1, Kz + 1):
    # n^-3/2 upper: 1/(n*sqrt(n)) with sqrt lower
    sl = isqrt(n * SZ * SZ)  # <= sqrt(n) SZ
    accz += -(-(SZ * SZ * SZ) // (n * sl))
zeta_up = F(accz, SZ * SZ) + 2 / sqrt_lo(F(2 * Kz + 1, 2))
print("  zeta(3/2) <= %.8f ; 2 zeta/pi^2 <= %.6f" % (float(zeta_up), float(2 * zeta_up / PI_LO ** 2)))
assert 2 * zeta_up / PI_LO ** 2 < F("0.5294")
assert 18 ** 3 * 7 ** 3 * 9 * (9 ** 2 + 7 ** 2) < M
row("(Q,t)=(1,8) slope", 1, 1, 8, 8, ".0899", ".01", ".117", ".01", ".0005", ".002", "slope")

# =============== Section 4: diagonal ===============
def diag(Q, P, C, J=N):
    W, Hh = ".093999", ".006"
    w, h, p, c, err, ok = row("diag Q=%d" % Q, Q, Q, Q, Q, W, Hh, P, C, ".0005", ".002", "line")
    mu = w * (1 - p) - err
    Aw, Ah, Ap, Ac = dec(w), dec(h), dec(p), dec(c)
    # a_j = 2|U^(j)||P^(j)| <= 2 * tabprod / (pi^4 h c j^4)
    base = F(2, 1 << (4 * SS)) / (PI_LO ** 4 * h * c)
    accs = 0
    accg = {}
    capguess = 100
    gsq = {}
    for j in range(1, J + 1):
        val = sinU(Aw, j) * sinU(Ah, j) * sinU(Ap, j) * sinU(Ac, j)  # scale 2^256
        j4 = j ** 4
        accs += -(-(val * EXTRA * sqrtU[j]) // (j4 * SQ))
    top = accs * base / EXTRA + 4 / (PI_LO ** 2 * isqrt(J))
    cap = (top / mu) ** 2
    capi = int(cap)
    print("  diag Q=%d: w(1-p)=%.6f Err<=%.6f mu>=%.6f top<=%.6f cap=%.3f" % (Q, float(w * (1 - p)), float(err), float(mu), float(top), float(cap)))
    B0, B1, u, H, v, Kk = B01(w, h, p, c)
    T = M * F("0.0005") / Q - 1
    surv = []
    for r in range(1, capi + 1):
        acc = 0
        for j in range(1, J + 1):
            val = sinU(Aw, j) * sinU(Ah, j) * sinU(Ap, j) * sinU(Ac, j)
            g = gcd(j, r)
            acc += -(-(val * EXTRA * sqrtU[g]) // (j ** 4 * SQ))
        lineside = acc * base / EXTRA / sqrt_lo(r) + 2 / (PI_LO ** 2 * J)
        errp = Q * sqrt_up(F(r)) / sqrt_lo(M) * B1 + sqm / T * B0  # (3): Q sqrt(r/m) B1
        lhs = w * (1 - p)
        survives = lhs <= errp + lineside
        print("    r=%d: line sum <= %.6f, Err' <= %.6f, total %.6f vs w(1-p) %.6f -> %s" % (
            r, float(lineside), float(errp), float(lineside + errp), float(lhs), "SURVIVES" if survives else "excluded"))
        if survives:
            surv.append(r)
    return capi, surv

for Q, P, C, expect in ((1, ".493", ".04", [1, 2, 3, 4]), (2, ".213", ".01", [1, 2]), (3, ".13", ".01", [1])):
    capi, surv = diag(Q, P, C)
    print("  Q=%d cap=%d survivors=%s (XII15 Prop 5 list %s) %s" % (Q, capi, surv, expect, "MATCH" if set(surv) <= set(expect) else "EXTRA"))

# =============== Section 6: the seven rows of #68 at M = 10^16 (d = gcd(X, m) = 7) ===============
print("--- #68 rows at M = 1e16 ---")
alpha, beta = F(".115"), F(".085")
T68 = F("0.00001")
m4_7 = fourth_root_up(F(7, M))
print("  (7/M)^(1/4) <= %.8f" % float(m4_7))
L68 = F(".0424")
# T1 = floor((E-5)/2), E = ceil(.085 m): T1 >= (.085m - 5)/2 - 1/2 = .0425m - 3 >= .0424 m for m >= 3e4
assert F(".0425") * M - 3 >= L68 * M
a068 = F(".026")
e168 = 1 / (400 * L68)
lam68 = a068 * (1 - PI_HI ** 2 / 6 * e168 ** 2) - (1 + PI_HI ** 2 / 4 * e168 ** 2) / (3 * a068 * 80 ** 2)
def lim68(length, q, u, U, trim=F(".001")):
    assert q * T68 + F(q + 1, M) < trim
    return 7 * (max(F(0), 1 - (length - 2 * trim - F(9, M)) * u) / (2 * q) + F(U, 2 * M) + T68 * U)
def test68(label, g, length, q, limit, W, Hh, P, Rr, first=False):
    w, h, p, r = map(F, (W, Hh, P, Rr))
    assert h <= w and r <= p and w + h < 1 and p + r < 1
    supp_ok = w + h <= g * (length - F(5, M))
    plat_ok = p - r >= limit + F(2 * g, M)
    assert limit < 1
    T = L68 * M if first else T68 * M - 1
    B0, B1, u, H, v, Kk = B01(w, h, p, r)
    err = sqrt_up(q) * m4_7 * B1 + sqm / T * B0
    left = (w - p) * (lam68 if first else 1)
    print("  #68 %s: d0=%.6f p-r=%.6f plateau %s support %s B0=%.4f B1=%.4f" % (label, float(limit), float(p - r),
          "ok" if plat_ok else "FAILS", "ok" if supp_ok else "FAILS", float(B0), float(B1)))
    report("#68 " + label, left, err)
print("  lambda68 = %.6f" % float(lam68))
test68("extraction", 7, beta, 1, 7 * a068, ".45", ".14", ".25", ".065", True)
test68("long", 7, alpha, 1, lim68(alpha, 1, 7, 7, F(".0001")), ".78", ".024", ".736", ".024")
test68("short Q=3", 7, beta, 3, lim68(beta, 3, 7, 7), ".56", ".03", ".52", ".026")
test68("short Q4-80", 7, beta, 80, lim68(beta, 4, 7, 7), ".50", ".09", ".43", ".05")
test68("short U14-400", 7, beta, 80, lim68(beta, 1, 14, 400), ".50", ".09", ".43", ".05")
for gg in (1, 4):
    test68("cross g=%d" % gg, gg, beta, 8, 392 * (T68 + F(1, M)), ".06", ".024", ".03", ".02")
test68("interior", 7, beta, 1, 245 * (T68 + F(1, M)), ".50", ".09", ".43", ".05")
# the small size facts of #68 at 1e16
assert 7 * 2 ** 51 >= M > 7 * 2 ** 50
assert 49 * (F(".098") - F(24, M)) > 4 and 245 * (F(".083") - F(9, M)) > 7
assert F(M, 16) + 4 < F(".085") * M and M // 7 > 80
print("  #68 size facts at 1e16 ok (i >= 51; 49(.098-24/M) > 4; 245(.083-9/M) > 7; m/16+4 < .085m)")
print("done %.1fs; failures: %s" % (time.time() - t0, [o[0] for o in out if not o[3]]))
