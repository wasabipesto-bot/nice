# Auditor's exact checks of the scalar content of round 14's frozen statements (exact rationals/integers only).
from fractions import Fraction as Fr
import math

fails = []
def check(cond, msg):
    if not cond:
        fails.append(msg)
    return cond

def cdiv(a, b): return (a + b - 1) // b
def E41(m): return cdiv(84 * m, 1000)
def E41p(m): return cdiv(116 * m, 1000)
def T41(m): return max(E41(m) - 5, 0) // 2
def Lw(b): return (b + 5 - 1) // 5

U = [Fr(626, 10000), Fr(442, 10000), Fr(31251, 1000000), Fr(221, 10000), Fr(15626, 1000000),
     Fr(11049, 1000000), Fr(7813, 1000000), Fr(5526, 1000000), Fr(3911, 1000000), Fr(2773, 1000000)]
def uk(k): return U[k - 8] if 8 <= k <= 17 else Fr(0)   # ukq14 k for k >= 8 (k<8 truncates to index 0: unused)
kfst = {1: 9, 8: 9, 3: 8}; klst = {1: 14, 8: 16, 3: 16}
gd = {1: 1, 8: 4, 3: 3}; Kg = {1: 3, 8: 24, 3: 3}
cg = lambda g: 3 if g == 1 else 1
Bodd = {1: 83, 8: 83, 3: 31}; Beven = {1: 6300, 8: 6300, 3: 2310}; Rev = {1: 384, 8: 384, 3: 128}
Dint = {1: 12, 8: 3, 3: 2}
c4199 = Fr(4199, 100000)
m0 = 3 * 2 ** 23

# ---- A0 t41_ge: 4199/100000 m <= T41 m  iff m >= 300000 (exact): analytic + scan
lastfail = None
for m in range(1, 1200001):
    if c4199 * m > T41(m):
        lastfail = m
print("A0: largest failing m in [1,1.2e6]:", lastfail)
check(lastfail == 299619, "A0 largest failing m")
# analytic: E41 m >= 84m/1000 so T41 >= (84m/1000 - 6)/2 = .042m - 3 >= .04199m iff m >= 300000 (covers all m)

# ---- A2 cost14 at the worst case (m = m0, T = .04199 m), exact; also at several larger (m, T)
def cost(d, m, T):
    s = Fr(0)
    for k in range(kfst[d], klst[d] + 1):
        s += (uk(k) - uk(k + 1)) * (2 * cg(gd[d]) * (gd[d] + Fr(Kg[d] * 2 ** k) / T) * (Fr(m + 1) / m))
    s += uk(klst[d] + 1) * (2 * Fr(m + 1) / T) + Fr(8) / Fr(m + 1) ** 3
    return s
for d in (1, 8, 3):
    c = cost(d, Fr(m0), c4199 * m0)
    ct = c - sum((uk(k) - uk(k + 1)) * Fr(1, 2) for k in range(kfst[d], klst[d] + 1)) \
        - uk(klst[d] + 1) * (2 * Fr(m0 + 1) / (c4199 * m0) - Fr(472, 10))
    print("A2 d=%d cost=%.6f margin=%.6f  (the text's form, with -1/2 and 47.2: %.6f)" % (d, float(c), float(Fr(1, 2) - c), float(ct)))
    check(c < Fr(1, 2), "A2 worst d=%d" % d)
    for (mm, TT) in [(m0 + 1, c4199 * (m0 + 1)), (2 * m0, c4199 * 2 * m0), (Fr(m0), Fr(m0)), (10 ** 30, c4199 * 10 ** 30)]:
        check(cost(d, Fr(mm), Fr(TT)) <= c, "A2 monotone d=%d" % d)
    # below m0 it fails at some i: report the first i (going down) where the worst case is >= 1/2
    for i in range(22, 10, -1):
        mm = 3 * 2 ** i
        if cost(d, Fr(mm), c4199 * mm) >= Fr(1, 2):
            print("   A2 d=%d first fails going down at i=%d" % (d, i)); break
check(all(uk(k) >= uk(k + 1) for k in range(8, 18)), "u monotone")

# ---- A1 ubound_r14: first bound at r=2^k (decreasing up to T), second bound sqrt(m/d)/T, exact squares
minrel = None
for i in range(23, 201):
    m = 3 * 2 ** i
    for TT, lab in ((T41(m), "T41"), (c4199 * m, ".04199m")):
        T = Fr(TT)
        for d in (1, 8, 3):
            check(Fr(2 ** (klst[d] + 1)) <= T, "A1 2^k<=T")
            for k in range(kfst[d], klst[d] + 2):
                r = 2 ** k
                lhs = (1 + Fr(r * r) / (4 * T * T)) ** 2      # bound^2 * r
                rhs = uk(k) ** 2 * r
                ok = lhs < rhs
                check(ok, "A1 first bound i=%d d=%d k=%d %s" % (i, d, k, lab))
                rel = (rhs - lhs) / rhs
                if minrel is None or rel < minrel[0]:
                    minrel = (rel, i, d, k, lab)
                # second bound for r >= T: sqrt(r)/T <= sqrt(m/d)/T
                check(Fr(m, d) < uk(k) ** 2 * T * T, "A1 second bound i=%d d=%d k=%d" % (i, d, k))
print("A1: least relative margin of the squared first bound: %.4g at i=%d d=%d k=%d (%s)" % (float(minrel[0]), *minrel[1:]))
for d in (1, 8, 3):
    k = klst[d] + 1; T = c4199 * m0
    print("A1: second bound margin d=%d: %.4f" % (d, float(1 - Fr(m0, d) / (uk(k) ** 2 * T * T))))

# ---- A6a theta14: theta <= R^(3/4)/(2 T sqrt(gamma)) <= .001 at the extremes (squares of squares)
for R in (1, 3, 128, 384):
    g = Fr(442, 10000); T = c4199 * m0
    # theta^4 <= R^3 / (16 T^4 g^2)  vs (1/1000)^4
    check(Fr(R ** 3) / (16 * T ** 4 * g * g) <= Fr(1, 1000) ** 4, "A6a theta R=%d" % R)
# sin(pi x) >= 3.14 x on [0,.001]: pi(1 - (pi x)^2/6) >= 3.14 with pi > 3.14159, (pi*.001)^2/6 < 1.7e-6
check(Fr(314159, 100000) * (1 - Fr(4, 10 ** 6)) >= Fr(314, 100), "A6a 3.14")

# ---- A6 / A7: the largest integer |t| that survives  gamma*(3.14*.04199*M*theta)^2 <= R*sqrt(R)
c = Fr(314, 100) * c4199
def survives(gamma, R, mtheta):   # gamma*(c*mtheta)^2 <= R^(3/2)  <=>  (gamma*(c*mtheta)^2)^2 <= R^3
    v = gamma * (c * mtheta) ** 2
    return v * v <= Fr(R) ** 3
for d in (1, 8, 3):
    gamma = uk(kfst[d])
    # odd r: R = r <= 3 (d = 1, 8), r = 1 (d = 3); |t| = m*theta
    R = 1 if d == 3 else 3
    tmax = max(t for t in range(0, 200) if survives(gamma, R, Fr(t)))
    print("A6 d=%d gamma=%s R=%d largest surviving |t| = %d (frozen bound %d)" % (d, gamma, R, tmax, Bodd[d]))
    check(tmax <= Bodd[d], "A6 d=%d" % d)
    # even r: R = r <= Rev; |t| = 2 m theta, t = 2 mod 4
    tmax = max(t for t in range(2, 20000, 4) if survives(gamma, Rev[d], Fr(t, 2)))
    print("A7 d=%d R=%d largest surviving |t| = %d (frozen bound < %d)" % (d, Rev[d], tmax, Beven[d]))
    check(tmax < Beven[d], "A7 d=%d" % d)
# the largest even divisor of m/d below 2^kfst
for i in (23, 24, 57, 100):
    m = 3 * 2 ** i
    for d in (1, 8, 3):
        md = m // d
        best = max(r for r in range(2, 2 ** kfst[d], 2) if md % r == 0)
        check(best == Rev[d], "Rev i=%d d=%d" % (i, d))
print("A7: largest even r | m/d below 2^k0: 384, 384, 128 (i = 23, 24, 57, 100)")

# ---- N2 scalars s1..s6 of R14Skel for every i in 23..300 (no upper bound on i in the statement)
for i in range(23, 301):
    m = 3 * 2 ** i; E = E41(m)
    for d in (1, 8):
        D = Dint[d]
        qmax = 4 * d * Rev[d] - 2          # q even, q < 4 d Rev
        tmax = Beven[d] - 1
        check(12 * (m + 1) * d * D * tmax < m * m, "s1 i=%d d=%d" % (i, d))
        check(3 * (m // (4 * d * D)) + 2 * qmax * D + 6 <= E, "s2 i=%d d=%d" % (i, d))
    qmax = 4 * 3 * 128 - 2
    check(2 * (m // 24) + 4 * qmax + 6 <= E, "s3 i=%d" % i)
    # s4: m|t'| < 192(m+1)|t| with |t| <= 2309 (t = 2 mod 4: <= 2306) => |t'| < 444000
    tm = 2309
    tpmax = (192 * (m + 1) * tm - 1) // m
    check(tpmax < 444000, "s4 i=%d" % i)
    if i >= 25:
        check(71 * 3 * 443999 * 2 * 4 <= 10 * m, "s5 i=%d" % i)
    check(m // 24 + 4 * 2 * 2 + 6 <= E, "s6 i=%d" % i)
# s5 fails at i = 24 (so (6) is needed there), holds from i = 25
print("s5 at i=24:", 71 * 3 * 443999 * 2 * 4 <= 10 * 3 * 2 ** 24, " at i=25:", 71 * 3 * 443999 * 2 * 4 <= 10 * 3 * 2 ** 25)
print("s4 largest |t'| at i=23 with |t|<=2306:", (192 * (m0 + 1) * 2306 - 1) // m0)

# ---- R2: X P^2 / m = Z m/(16 d D^2) has exact denominator 3 (3 does not divide Z)
for i in (23, 24, 57, 200):
    m = 3 * 2 ** i
    for d in (1, 8):
        D = Dint[d]; P = m // (4 * d * D)
        check(P * 4 * d * D == m, "R2 P integral")
        for Z in (1, 5, -7, 2 ** 61 + 3, 11, -(2 ** 89 + 3)):  # 2^89+1 = 0 mod 3? no: 2^odd+1 = 0 mod 3 -> use -(2^89+3)
            v = Fr(d * Z * P * P, m)
            check(v.denominator == 3, "R2 denominator i=%d d=%d Z=%d" % (i, d, Z))
# R3: P = m/24 even (2k+P-1 odd) for i >= 23
check(all((3 * 2 ** i // 24) % 2 == 0 for i in range(23, 201)), "R3 P even")
# R1: m = 4 d D 2^k with k >= 0 for i >= 5
for i in range(5, 60):
    m = 3 * 2 ** i
    for d in (1, 8, 3):
        q, rr = divmod(m, 4 * d * Dint[d])
        check(rr == 0 and q & (q - 1) == 0, "R1 power i=%d d=%d" % (i, d))

# ---- N1: 12(E-4) > m and 8 <= E, E <= E' and len41 E + E' <= L + 1 (scan + all i)
for i in range(23, 201):
    m = 3 * 2 ** i
    check(12 * (E41(m) - 4) > m, "N1 12(E-4)>m i=%d" % i)
    check(8 <= E41(m) <= E41p(m), "E range")
first_bad = max(i for i in range(1, 23) if not 12 * (E41(3 * 2 ** i) - 4) > 3 * 2 ** i)
print("N1: 12(E-4) > m fails last at i =", first_bad)
check(all(E41(m) + E41p(m) <= Lw(m + 1) + 1 for m in range(1, 300001)), "len41 scan")

# ---- S5: the u-range of (6): t' = 12u - 443994, u < 74000 is every t' = 6 mod 12 with |t'| < 444000
S = set(t for t in range(-443999, 444000) if t % 12 == 6)
check(S == set(12 * u - 443994 for u in range(74000)), "u-range")
check(all(t % 4 == 2 for t in S), "u-range mod 4")
# conversely t = 2 mod 4 and 3 | t (forced by 3 | m and 3 | 18 y^3) means t = 6 mod 12
check(all((t % 4 == 2 and t % 3 == 0) == (t % 12 == 6) for t in range(-1000, 1000)), "6 mod 12")
check(3 * 2 ** 23 >= 443994, "no truncation")

print("FAILS:", fails if fails else "none")
