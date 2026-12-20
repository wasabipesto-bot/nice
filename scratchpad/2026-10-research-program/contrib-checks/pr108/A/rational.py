"""PR 108 referee A: the explicit estimates of PROOF.md §§1-4 in exact rational arithmetic (own code; audit.py read, not run).
pi from Euler's pi/4 = atan(1/2) + atan(1/3) (alternating series bounds); sine/cosine by Taylor with the
alternating-series remainder (arguments in [0, pi/2]); square roots by integer square roots of scaled rationals.
Two kinds of check: (G) the inequality as the proof writes it, with its generic constants (valid for all P >= 1,890,000
by the monotonicity stated in the note); (X) the underlying quantity at the smallest prime P = 1,890,019 exactly.
"""
from fractions import Fraction as F
from math import gcd, isqrt

ok_count = 0
fails = []


def chk(name, cond, *vals):
    global ok_count
    if cond:
        ok_count += 1
    else:
        fails.append(name)
    print(("ok  " if cond else "FAIL") + " " + name + "  " + "  ".join(str(v) for v in vals))


def fl(x, d=8):
    return float(x).__round__(d)


# ---- pi ----
def atan_bounds(x, n):        # x rational in (0,1): partial sums S_n, S_{n+1} bracket atan x (alternating)
    s, terms = F(0), []
    for k in range(n + 2):
        terms.append(F((-1) ** k) * x ** (2 * k + 1) / (2 * k + 1))
    a = sum(terms[:n + 1]); b = sum(terms[:n + 2])
    return min(a, b), max(a, b)


a2 = atan_bounds(F(1, 2), 40); a3 = atan_bounds(F(1, 3), 30)
PI_LO, PI_HI = 4 * (a2[0] + a3[0]), 4 * (a2[1] + a3[1])
assert PI_HI - PI_LO < F(1, 10 ** 20)


def fact(n):
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r


def sin_b(x, n=12):           # rational x in [0, 2]: bounds of sin x (alternating Taylor, terms decrease for x<=2)
    assert 0 <= x <= 2
    s = [F((-1) ** k) * x ** (2 * k + 1) / fact(2 * k + 1) for k in range(n + 2)]
    a, b = sum(s[:n + 1]), sum(s[:n + 2])
    return min(a, b), max(a, b)


def cos_b(x, n=12):
    assert 0 <= x <= 2
    s = [F((-1) ** k) * x ** (2 * k) / fact(2 * k) for k in range(n + 2)]
    a, b = sum(s[:n + 1]), sum(s[:n + 2])
    return min(a, b), max(a, b)


def sinpi_b(u):               # bounds on sin(pi u), u rational in [0, 1/2]
    lo, _ = sin_b(PI_LO * u); _, hi = sin_b(PI_HI * u)
    return lo, hi


def sqrt_b(x, scale=10 ** 12):  # bounds on sqrt(x), x >= 0 rational
    n = isqrt(int(x * scale * scale))
    lo = F(n, scale)
    hi = F(n + 1, scale)
    assert lo * lo <= x <= hi * hi
    return lo, hi


# ---- parameters ----
P0 = 1_890_019
m0, b0 = 8 * P0, 8 * P0 + 1
E0 = -(-2997 * P0 // 5000)
T0 = (E0 - 5) // 2
print("P0", P0, "E0", E0, "T0", T0, "L0", -(-b0 // 5))
PMIN = 1_890_000     # the generic bounds are checked at this lower endpoint (monotone in P, see notes)

# head: P0(8) and the bar
chk("head: 6216*8^(11/4) > 1,890,000 (i.e. 1,890,000^4 < 6216^4*8^11)", PMIN ** 4 < 6216 ** 4 * 8 ** 11)
chk("head: .6P - 1029 > .5994P for P >= 1.89e6 (.0006P > 1029)", F(6, 10000) * PMIN > 1029, F(6, 10000) * PMIN)
for P in (P0, 199_999_991):
    L = -(-(8 * P + 1) // 5); E = -(-2997 * P // 5000)
    chk("head (X): E-1 < L-P-1029 at P=%d" % P, E - 1 < L - P - 1029, E - 1, L - P - 1029)

# §1 T bounds: T >= (E-6)/2 >= .2997P - 3 > .29968P iff P > 150000; T <= (E-5)/2 < (.5994P+1-5)/2 < .3P
chk("§1: .2997P - 3 > .29968P at P=1.89e6", F(2997, 10000) * PMIN - 3 > F(29968, 100000) * PMIN)
chk("§1 (X): .29968P0 < T0 < .3P0", F(29968, 100000) * P0 < T0 < F(3, 10) * P0, T0, fl(F(T0, P0), 7))
chk("§1: b/T < (8P+1)/(.29968P) < 26.7 at P=1.89e6 (decreasing)", F(8 * PMIN + 1) / (F(29968, 100000) * PMIN) < F(267, 10))
chk("§1 (X): b0/T0 < 26.7", F(b0, T0) < F(267, 10), fl(F(b0, T0)))
# median cost: 2b sqrt(m)/T^2 = 2 (b/T)^2 sqrt(m)/b < 2*26.7^2/sqrt(m) <= 2*26.7^2/3888 (m >= 3888^2)
chk("§1: 3888^2 <= 8*1.89e6", 3888 ** 2 <= 8 * PMIN)
med = 2 * F(267, 10) ** 2 / 3888 + F(8, (8 * PMIN + 1) ** 3)
chk("§1: 2*26.7^2/3888 + 8/b^3 < .367", med < F(367, 1000), fl(med))
sm = sqrt_b(F(m0))
chk("§1 (X): 2 b0 sqrt(m0)/T0^2 + 8/b0^3 < .367", 2 * b0 * sm[1] / T0 ** 2 + F(8, b0 ** 3) < F(367, 1000), fl(2 * b0 * sm[1] / T0 ** 2))
# even: r = P: 2 b sqrt(P)/T^2 = 2 (b/T)^2 sqrt(P)/b < 2*26.7^2/(8 sqrt P) ; sqrt(1.89e6) > 1374
chk("§1: 1374^2 <= 1.89e6", 1374 ** 2 <= PMIN)
mede = 2 * F(267, 10) ** 2 / (8 * 1374) + F(8, (8 * PMIN + 1) ** 3)
chk("§1: even median 2*26.7^2/(8*1374) + 8/b^3 < .130", mede < F(13, 100), fl(mede))
sp = sqrt_b(F(P0))
chk("§1 (X): 2 b0 sqrt(P0)/T0^2 < .130", 2 * b0 * sp[1] / T0 ** 2 + F(8, b0 ** 3) < F(13, 100), fl(2 * b0 * sp[1] / T0 ** 2))

# weights w_j >= 2W(jP/b), 2W(t) = (2 - t + sin(pi t)/pi)/2 on [0,2], 1-Lipschitz (|2W'| = (1-cos pi t)/2 <= 1),
# jP/b = j/8 - j/(8b): 2W(jP/b) <= 2W(j/8) + j/(8b).
wl = [None, 999, 988, 960, 910, 835, 738, 624, 501, 377, 263, 166, 91, 41, 13, 2]
w = [None] + [F(v, 1000) for v in wl[1:]]
for j in range(1, 16):
    t = F(j, 8)
    u = t if t <= 1 else t - 1         # sin(pi t) = sin(pi u) for t<=1, = -sin(pi u) for 1<t<2 (u=t-1)
    uu = u if u <= F(1, 2) else 1 - u
    s_lo, s_hi = sinpi_b(uu)
    if t <= 1:
        val_hi = (2 - t + s_hi / PI_LO) / 2
    else:
        val_hi = (2 - t - s_lo / PI_HI) / 2
    bound = val_hi + F(j, 8 * (8 * PMIN + 1))
    chk("§1: w_%d = %s >= 2W(jP/b)" % (j, w[j]), bound < w[j], fl(bound, 6))
chk("§1: sum w_j = 7.508", sum(w[1:]) == F(7508, 1000), sum(w[1:]))
W = sum(w[1:])

# §2 odd x
chk("§2: .367 + 7.508*.0175 < .5", F(367, 1000) + W * F(175, 10000) < F(1, 2), fl(F(367, 1000) + W * F(175, 10000)))
s0175 = sqrt_b(F(175, 10000))
r8 = sqrt_b(F(8) ** 3)   # 8^(3/2); 8^(3/4) = sqrt(8^(3/2))
e34_hi = sqrt_b(r8[1])[1]
th = e34_hi / (2 * F(29968, 100000) * PMIN * s0175[0])
chk("§2: theta <= 8^(3/4)/(2T sqrt .0175) < .001", th < F(1, 1000), fl(th, 10))
s_lo, _ = sinpi_b(F(1, 1000))
chk("§2: sin(pi u) >= 3.14u on [0,.001] (sin(pi u)/u decreasing; value at .001)", s_lo > F(314, 100) / 1000)
mth = F(267, 10) * e34_hi / (F(314, 100) * s0175[0])
chk("§2: m theta <= 26.7*8^(3/4)/(3.14 sqrt .0175) < 310", mth < 310, fl(mth))
th_in = (F(1, 2) - F(15 * 310, 8 * PMIN)) / 15
chk("§2: inactive theta >= (.5 - 15*310/m)/q > .03", th_in > F(3, 100), fl(th_in))
s03 = sinpi_b(F(3, 100))[0]
Ui = r8[1] / (F(29968, 100000) * PMIN) ** 2 / s03 ** 2   # r^(3/2)/(T^2 sin^2)
chk("§2: inactive |U| <= 8^(3/2)/(T^2 sin^2(.03 pi)) < 1e-8", Ui < F(1, 10 ** 8), float(Ui))
# Gauss non-nearest: <= 448/T^2 per active j before multiplier; times sum w <= 7.508
gn = 448 * W / (F(29968, 100000) * PMIN) ** 2 + 15 * F(1, 10 ** 8)
chk("§2: 448*7.508/T^2 + 15e-8 < 1e-6", gn < F(1, 10 ** 6), float(gn))

# §2.1 scaled coefficient sums: .854 D 26.7^2/3888 + 8/b^3 < .184 / .201 (D = 1.17, 1.282)
chk("§2.1: (1+1/sqrt2)/2 < .854", (1 + 1 / sqrt_b(F(2))[0]) / 2 < F(854, 1000))
for D, c in ((F(117, 100), F(184, 1000)), (F(1282, 1000), F(201, 1000))):
    v = F(854, 1000) * D * F(267, 10) ** 2 / 3888 + F(8, (8 * PMIN + 1) ** 3)
    chk("§2.1: .854*%s*26.7^2/3888 + 8/b^3 < %s" % (D, c), v < c, fl(v, 6))
chk("§2.1: 4/pi + change(60) + tails < 1.282", 4 / PI_LO + PI_HI * 121 * F(605, 10) / (8 * PMIN + 1) + F(32, 100) * (F(1, 3600) + F(1, 60)) < F(1282, 1000),
    fl(4 / PI_LO + PI_HI * 121 * F(605, 10) / (8 * PMIN + 1) + F(32, 100) * (F(1, 3600) + F(1, 60))))
chk("§2.1: 1.16 + change(60) + tails < 1.17", F(116, 100) + PI_HI * 121 * F(605, 10) / (8 * PMIN + 1) + F(32, 100) * (F(1, 3600) + F(1, 60)) < F(117, 100))

# §2.2 case I envelope
cr = {2: F(708, 1000), 4: F(501, 1000), 8: F(354, 1000)}
for r, c in cr.items():
    chk("§2.2: c_%d >= 1/sqrt(%d)" % (r, r), c * c * r >= 1)
chk("§2.2: 8m/(3.14T) < 68.1 (via 8*26.7/3.14)", 8 * F(267, 10) / F(314, 100) < F(681, 10))
chk("§2.2: m/(3.14T) < 8.52 (via 26.7/3.14)", F(267, 10) / F(314, 100) < F(852, 100))
chk("§2.2: nearest distance j|tau|/(8qm) <= 15*310/(8m) < .001", F(15 * 310, 64 * PMIN) < F(1, 1000))


def C(q, t):
    return sum(w[j] * cr[8 // gcd(8, j)] * min(F(1), (F(681, 10) * q / (j * t)) ** 2) for j in range(q, 16, q) if j != 8)


rows = [(1, 1, 65, F(3130, 1000), 6, 99), (1, 67, 143, F(594, 1000), 4, 80), (3, 1, 101, F(909, 1000), 4, 51),
        (3, 103, 125, F(198, 1000), 4, 45), (5, 1, 107, F(429, 1000), 4, 35), (7, 1, 87, F(228, 1000), 4, 29),
        (9, 1, 67, F(134, 1000), 4, 24)]
chk("§2.2: .367 + .132 + 1e-6 < .5 (C >= .132 necessary)", F(367, 1000) + F(132, 1000) + F(1, 10 ** 6) < F(1, 2))
for q in range(1, 16, 2):
    sub = [r for r in rows if r[0] == q]
    nxt = 1
    for (_, a, bnd, cmax, J0, V1) in sub:
        chk("§2.2: rows contiguous q=%d from t=%d" % (q, a), a == nxt)
        chk("§2.2: C(%d,%d) <= %s" % (q, a, cmax), C(q, a) <= cmax, fl(C(q, a), 5))
        chk("§2.2: q^2 V1^3 + J0^3 t^2 < 1,890,000 (q=%d,t<=%d)" % (q, bnd), q * q * V1 ** 3 + J0 ** 3 * bnd ** 2 < 1_890_000,
            q * q * V1 ** 3 + J0 ** 3 * bnd ** 2)
        H = F(117, 100) * (F(852, 100) / V1) ** 2 + F(36, 100) * (F(1, (J0 - 1) ** 3) + F(1, 2 * (J0 - 1) ** 2))
        v = F(184, 1000) + cmax * H + F(2, 10 ** 6)
        chk("§2.2: .184 + C H + 2e-6 < .245 (q=%d,t=%d)" % (q, a), v < F(245, 1000), fl(v, 5))
        nxt = bnd + 2
    chk("§2.2: C(%d,%d) < .132 (exclusion above)" % (q, nxt), C(q, nxt) < F(132, 1000), fl(C(q, nxt), 5))
# V(0) > .49 for sin^2 weights: (1 - D_T(s/m))/2, |s|_m >= 100 -> D_T <= (m/(3.14 T 100))^2 <= (8.52/100)^2
chk("§2.2: (1-(8.52/100)^2)/2 > .49", (1 - (F(852, 100) / 100) ** 2) / 2 > F(49, 100))
chk("§2.2: |c(u)| <= .18/|u|^3 for |u|>=3 (1/(2 pi (1-1/9)) < .18)", 1 / (2 * PI_LO * (1 - F(1, 9))) < F(18, 100))
chk("§2.2: small-step case: 15*100/(8b) < .005", F(1500, 8 * (8 * PMIN + 1)) < F(5, 1000))
chk("§2.2: small-step: 100T/m < 4 (T < .3P)", 100 * F(3, 10) / 8 < 4)
chk("§2.2: small-step: 6 runs * 1/(2*.12) / (T/2) < .001", 6 / (2 * F(12, 100)) / (F(29968, 100000) * PMIN / 2) < F(1, 1000))

# §2.3 case II
v = F(367, 1000) + F(501, 1000) * (F(267, 10) / (F(314, 100) * 17)) ** 2 + F(1, 10 ** 6)
chk("§2.3: .367 + .501(26.7/(3.14*17))^2 + 1e-6 < .5", v < F(1, 2), fl(v, 5))
chk("§2.3: 180^3 + 34^3*15^2 < m", 180 ** 3 + 34 ** 3 * 15 ** 2 < 8 * PMIN)
chk("§2.3: ceil(2 sqrt m)+4 < .01m", isqrt(4 * 8 * PMIN) + 1 + 4 < F(8 * PMIN, 100))
chk("§2.3: .051m < .5994P - 6", F(51, 1000) * 8 * PMIN < F(5994, 10000) * PMIN - 6)
v = F(1282, 1000) * (F(267, 10) / (F(314, 100) * 180)) ** 2
chk("§2.3: 1.282(26.7/(3.14*180))^2 < .003", v < F(3, 1000), fl(v, 6))
chk("§2.3: coefficients <= .16/34^2 for |i|>=35: 2/(pi(4*34^2-1))*... ", 2 / (PI_LO * (4 * 34 ** 2 - 1)) <= F(16, 100) / 34 ** 2)
mh = 4 * PMIN - 1
v = F(16, 100) * F(267, 10) / 34 ** 2 + F(32, 100) * (F(1, mh ** 2) + F(1, mh))
chk("§2.3: tail .16*26.7/34^2 + .32(...) < .004", v < F(4, 1000), fl(v, 6))
v0 = 2 / PI_HI - F(3, 1000) - F(4, 1000)
chk("§2.3: V(0) > 2/pi - .007 > .629", v0 > F(629, 1000), fl(v0, 5))
vm = 2 / (3 * PI_LO) + F(7, 1000) + 2 * PI_HI / (8 * PMIN + 1)
chk("§2.3: |V(m)| < 2/(3pi) + .007 + 2pi/b < .220", vm < F(220, 1000), fl(vm, 5))
v = F(201, 1000) + F(501, 1000) * F(220, 1000) + F(1, 10 ** 6)
chk("§2.3: .201 + .501*.220 + 1e-6 < .629/2", v < F(629, 2000), fl(v, 5))

# §3 even x
v = F(13, 100) + W * F(49, 1000)
chk("§3: .130 + 7.508*.049 < .5", v < F(1, 2), fl(v, 5))
s049 = sqrt_b(F(49, 1000))
z = 1 / (2 * F(29968, 100000) * PMIN * s049[0])
chk("§3: z <= 1/(2T sqrt .049) < .001", z < F(1, 1000), float(z))
v = 8 / (F(29968, 100000) * F(314, 100) * s049[0])
chk("§3: 8Pz <= 8/(.29968*3.14*sqrt .049) < 40", v < 40, fl(v, 4))
d = (1 - F(15 * 40, 8 * PMIN)) / 15
chk("§3: (1 - 15*40/(8P))/Q > .06", d > F(6, 100), fl(d, 5))
v = 1 / (2 * F(6, 100) * F(29968, 100000) * PMIN) ** 2
chk("§3: D_T at distance .06 <= 1/(T^2 (2*.06)^2) < 1e-8", v < F(1, 10 ** 8), float(v))
s = sum(F(1, i * i) for i in range(1, 16))
chk("§3: sum_{i<=15} 1/i^2 < 1.65", s < F(165, 100), fl(s, 5))
v = F(13, 100) + F(165, 100) * (F(852, 100) / 18) ** 2 + F(1, 10 ** 6)
chk("§3: |t|>=18 excluded: .130 + 1.65(8.52/18)^2 + 1e-6 < .5", v < F(1, 2), fl(v, 6))
chk("§3: Q>=10 excluded: .130 + w10 + 1e-6 < .5", F(13, 100) + w[10] + F(1, 10 ** 6) < F(1, 2))
# §3.1
chk("§3.1: 2(E-7) - 324 > P at P >= 1.89e6 (E >= .5994P)", 2 * (F(5994, 10000) * PMIN - 7) - 324 > PMIN)
chk("§3.1 (X): 2(E0-7) - 324 > P0", 2 * (E0 - 7) - 324 > P0, 2 * (E0 - 7) - 324)
chk("§3.1: 64*10*9*17 < m", 64 * 10 * 9 * 17 < 8 * PMIN)
# §3.2
# sin(2 pi T/P) < .96 for .29968 < T/P < .3 : the argument 2 pi u lies in (1.8829, 1.885) > pi/2, sine decreasing there
u_lo = F(29968, 100000)
xlo = 2 * PI_LO * u_lo
chk("§3.2: 2 pi .29968 > pi/2", xlo > PI_HI / 2)
sv = sin_b(xlo)[1]
chk("§3.2: sin(2 pi T/P) <= sin(2 pi .29968) < .96", sv < F(96, 100), fl(sv, 6))
v = (F(96, 100) / (2 * F(314, 100) * u_lo)) ** 2
chk("§3.2: (.96/(2*3.14*.29968))^2 < .265", v < F(265, 1000), fl(v, 6))
v = F(13, 100) + w[2] * F(265, 1000) + sum(w[2 * i] * (F(852, 100) / (16 * i)) ** 2 for i in range(2, 8)) + F(1, 10 ** 6)
chk("§3.2: |t|=16 sum < .5", v < F(1, 2), fl(v, 6))
s_lo, _ = sinpi_b(F(1, 1000))
chk("§3.2: sin(pi u) >= 3.1415u for u <= 1/P", s_lo > F(31415, 10000) / 1000)
sv = sinpi_b(u_lo)[1]
v = sv / (F(31415, 10000) * u_lo)
chk("§3.2: sin(.29968 pi)/(.29968*3.1415) < .859", v < F(859, 1000), fl(v, 6))
v = F(13, 100) + w[8] * F(859, 1000) ** 2 + F(1, 10 ** 6)
chk("§3.2: Q=8: .130 + .501*.859^2 + 1e-6 < .5", v < F(1, 2), fl(v, 6))
# (X) at P0 with exact T0: D_T(1/P0) and D_T(2/P0)
def DT_hi(T, num, P):          # upper bound of (sin(pi T u)/(T sin(pi u)))^2, u = num/P, pi T u in (pi/2, pi) or < pi/2
    x_lo, x_hi = PI_LO * T * num / P, PI_HI * T * num / P
    if x_hi <= PI_LO / 2:
        sn = sin_b(x_hi)[1]
    else:
        assert x_lo >= PI_HI / 2 and x_hi <= 2
        sn = sin_b(x_lo)[1]   # sine decreasing on [pi/2, 2]: sin(x) <= sin(x_lo)
    den = T * sinpi_b(F(num, P))[0]
    return (sn / den) ** 2
chk("§3.2 (X): D_T0(1/P0) <= .859^2", DT_hi(T0, 1, P0) <= F(859, 1000) ** 2, fl(DT_hi(T0, 1, P0), 6))
chk("§3.2 (X): D_T0(2/P0) < .265", DT_hi(T0, 2, P0) < F(265, 1000), fl(DT_hi(T0, 2, P0), 6))

# §4 sweep numbers
chk("§4: (6 + 1.6 sqrt P)/P < .002 at P=1.89e6 (decreasing)", (6 + F(16, 10) * sqrt_b(F(PMIN))[1]) / PMIN < F(2, 1000))
chk("§4: 16(.4 - 1/1374)^2 > 2", 16 * (F(4, 10) - F(1, 1374)) ** 2 > 2)
chk("§4: step < .010P: (32*.4 sqrt P + 58)/P", (32 * F(4, 10) * sqrt_b(F(PMIN))[1] + 58) / PMIN < F(1, 100))
chk("§4: cube index |k| <= 4 + 4*.4 sqrt P stays in the windows (k >= -E, k <= E-5)", 4 + F(16, 10) * sqrt_b(F(PMIN))[1] < F(5994, 10000) * PMIN - 5)
chk("§4: .58P + 3 < .5994P (square window)", F(58, 100) * PMIN + 3 < F(5994, 10000) * PMIN)
chk("§4: .02P - 1 >= 1 target nonempty", F(2, 100) * PMIN - 1 > 10)

print("checked", ok_count, "failed", len(fails), fails)
