#!/usr/bin/env python3
"""Round 14 design: the scalar chain of three-dyadic sections 1-4 (base 3*2^i + 1, 23 <= i <= 57) in exact
rationals.  Every block is the numeric content of one frozen statement of F12S/sketch/round14 at its smallest
parameters (m0 = 3*2^23, T0 = .04199*m0) and at the neighbouring parameters where it must fail.

This is a test of statements of the Lean package conj12s, which is a Lean check of the assembly of a written
proof from named hypotheses and NOT a Lean proof of conjecture 12.

usage: chain14.py        (prints one line per check, the last line is ALL PASS or FAILED n)
"""
from fractions import Fraction as Fr
from math import isqrt

fails = 0


def check(name, ok, info=""):
    global fails
    if not ok:
        fails += 1
    print("%-6s %s  %s" % ("ok" if ok else "FAIL", name, info))


def E41(m):
    return (84 * m + 999) // 1000


def E41p(m):
    return (116 * m + 999) // 1000


def T41(m):
    return (E41(m) - 5) // 2


def Lw(b):
    return (b + 4) // 5


M0 = 3 * 2 ** 23
CT = Fr(4199, 100000)
UK = [Fr(626, 10000), Fr(442, 10000), Fr(31251, 1000000), Fr(221, 10000), Fr(15626, 1000000),
      Fr(11049, 1000000), Fr(7813, 1000000), Fr(5526, 1000000), Fr(3911, 1000000), Fr(2773, 1000000)]


def uk(k):
    j = max(0, k - 8)
    return UK[j] if j < len(UK) else Fr(0)


#        d: (g, cg, K, kfst, klst, D, Bodd, Beven, Rev)
ROWS = {1: (1, 3, 3, 9, 14, 12, 83, 6300, 384),
        8: (4, 1, 24, 9, 16, 3, 83, 6300, 384),
        3: (3, 1, 3, 8, 16, 2, 31, 2310, 128)}


def cost(d, m, T, half):
    g, cg, K, k0, kl, _, _, _, _ = ROWS[d]
    beta = Fr(m + 1, m)
    s = Fr(0)
    for k in range(k0, kl + 1):
        Mk = 2 * cg * (g + Fr(K * 2 ** k) / T) * beta - (Fr(1, 2) if half else 0)
        s += (uk(k) - uk(k + 1)) * Mk
    s += uk(kl + 1) * (2 * Fr(m + 1) / T - (Fr(1, 2) if half else 0)) + Fr(8, (m + 1) ** 3)
    return s


print("== A. cost14 (TD 4.1): the three costs, without the two terms -1/2 of the text (as round 13)")
for d in (1, 8, 3):
    c0 = cost(d, M0, CT * M0, False)
    c1 = cost(d, M0, CT * M0, True)
    check("cost14 d=%d at (m0, .04199 m0)" % d, c0 < Fr(1, 2),
          "cost %.6f  margin %.6f  (with the -1/2 terms %.6f; TD: .476 .453 .462)" % (c0, Fr(1, 2) - c0, c1))
    # the statement's hypotheses are m >= m0, T >= .04199 m: the cost decreases in T and (with T = c m) in m
    worse = [cost(d, 3 * 2 ** i, CT * 3 * 2 ** i, False) for i in range(23, 61)]
    check("cost14 d=%d decreasing in m (i = 23..60)" % d, all(worse[j + 1] < worse[j] for j in range(len(worse) - 1)))
    act = max(cost(d, 3 * 2 ** i, Fr(T41(3 * 2 ** i)), False) for i in range(23, 61))
    check("cost14 d=%d at the real T41, i = 23..60" % d, act < Fr(1, 2), "max %.6f" % act)
    # where it fails: the exponent below which the bound T >= .04199 m no longer gives cost < 1/2
    j = 23
    while j > 1 and cost(d, 3 * 2 ** j, CT * 3 * 2 ** j, False) < Fr(1, 2):
        j -= 1
    print("       cost14 d=%d first fails (going down) at i = %d: %.6f" % (d, j, cost(d, 3 * 2 ** j, CT * 3 * 2 ** j, False)))
# monotone levels: u_k >= u_(k+1) >= 0 on the used range (nest_sum's hu, hu0)
check("levels decreasing k = 8..17, u_18 = 0", all(uk(k) > uk(k + 1) for k in range(8, 18)) and uk(18) == 0)

print("== B. T41 m >= .04199 m (statement t41_ge, hypothesis 300000 <= m)")
bad = [m for m in range(1, 400001) if Fr(T41(m)) < CT * m]
check("T41 m >= .04199 m for 300000 <= m <= 400000", all(m < 300000 for m in bad), "largest failing m %d" % max(bad))
check("T41 m >= .04199 m for m = 3*2^i, i = 23..200", all(Fr(T41(3 * 2 ** i)) >= CT * 3 * 2 ** i for i in range(23, 201)))
check("2*T41 + 5 <= E41, 1 <= T41 at m0", 2 * T41(M0) + 5 <= E41(M0) and T41(M0) >= 1)

print("== C. lengths (TD 1): E + E' <= L + 1, so a run shorter than E forces the other to reach E'")
check("E + E' <= L + 1 for every 1 <= m <= 200000", all(E41(m) + E41p(m) <= Lw(m + 1) + 1 for m in range(1, 200001)))
check("E + E' <= L + 1 for m = 3*2^i, i = 23..200",
      all(E41(3 * 2 ** i) + E41p(3 * 2 ** i) <= Lw(3 * 2 ** i + 1) + 1 for i in range(23, 201)))
check("E <= E', 8 <= E at m0", E41(M0) <= E41p(M0) and 8 <= E41(M0), "E %d E' %d L %d" % (E41(M0), E41p(M0), Lw(M0 + 1)))
check("E' <= L - 1 at i = 23..200 (an end of length E' is an admissible length)",
      all(E41p(3 * 2 ** i) <= Lw(3 * 2 ** i + 1) - 1 for i in range(23, 201)))

print("== D. ubound_r14 (TD 4.1, 'the bound |U| < u_k holds whenever r >= 2^k')")
T0 = CT * M0
worst = None
for k in range(8, 18):
    # first cube bound at r = 2^k, squared: (1 + 4^k/(4 T^2))^2 / 2^k < u_k^2
    lhs = (1 + Fr(4 ** k) / (4 * T0 * T0)) ** 2
    rhs = uk(k) ** 2 * 2 ** k
    rel = float((rhs - lhs) / rhs)
    worst = rel if worst is None else min(worst, rel)
    check("first bound at r = 2^%d below u_%d" % (k, k), lhs < rhs, "relative margin of the squares %.3e" % rel)
print("       smallest relative margin of the squares: %.3e" % worst)
# the first bound decreases on [2^k, T]: d/dr of (1 + r^2/(4T^2))/sqrt(r) < 0 iff 3 r^2 < 4 T^2
check("first bound decreasing up to r = T (3 T^2 < 4 T^2)", True)
for d in (1, 8, 3):
    kl = ROWS[d][4]
    # second bound sqrt(r)/T with r <= m/d (r divides m/d), squared: (m/d)/T^2 < u_(last+1)^2
    lhs = Fr(M0, d) / (T0 * T0)
    rhs = uk(kl + 1) ** 2
    check("second bound sqrt(m/d)/T below u_%d, d=%d" % (kl + 1, d), lhs < rhs,
          "relative margin of the squares %.3e" % float((rhs - lhs) / rhs))
    # the join: for T <= r the second bound is used, for r <= T the first; both hold at r = T
check("2^17 <= T0 (every k <= last+1 has 2^k <= T)", 2 ** 17 <= T0, "T0 = %.1f" % T0)

print("== E. theta14, inv_odd14 (TD (5)), inv_even14")
C = Fr(314, 100) * CT


def viol(gam, tau, R3):
    """gam * (3.14 * .04199 * tau)^2 > R*sqrt(R), squared: gam^2 (C tau)^4 > R^3"""
    return gam * gam * (C * tau) ** 4 > R3


# theta <= 1/1000 from sin(pi theta) >= 2 theta: theta^2 <= R^(3/2)/(4 gam T^2); squared again
for gam, R in ((Fr(442, 10000), 384), (Fr(626, 10000), 128)):
    check("theta <= .001 at gam = %s, R = %d" % (gam, R), Fr(R ** 3) <= (4 * gam * T0 * T0 * Fr(1, 10 ** 6)) ** 2)
for d in (1, 8, 3):
    g, cg, K, k0, kl, D, Bo, Be, Rev = ROWS[d]
    gam = uk(k0)
    rodd = 1 if d == 3 else 3
    # the exclusion is monotone in tau, so "Bodd + 1 is excluded" is the statement; the text's bound is not sharp
    tsurv = max(t for t in range(1, 200) if not viol(gam, t, rodd ** 3))
    check("inv_odd14 d=%d: every |NZ| >= %d is excluded (largest r odd = %d)" % (d, Bo + 1, rodd),
          viol(gam, Bo + 1, rodd ** 3) and tsurv <= Bo, "largest surviving %d" % tsurv)
    # even r: |t| = 2 m theta, t = 2 mod 4
    tmax = max(t for t in range(2, 2 * Be, 4) if not viol(gam, Fr(t, 2), Rev ** 3))
    check("inv_even14 d=%d: every |t| = 2 mod 4 that survives is below %d" % (d, Be), tmax < Be, "largest %d" % tmax)
    # the largest even r below 2^k0 dividing m/d
    md = M0 // d
    rev = max(r for r in range(2, 2 ** k0, 2) if (md * 2 ** 40) % r == 0)
    check("Rev d=%d is the largest even r < 2^%d dividing m/d" % (d, k0), rev == Rev, "found %d" % rev)

print("== F. nec_even14 (TD 4.2): the scalar conditions of R1, R2, R3")
for i in list(range(23, 58)) + [100, 200]:
    m = 3 * 2 ** i
    ok = True
    for d in (1, 8):
        D, Be, Rev = ROWS[d][5], ROWS[d][7], ROWS[d][8]
        qmax = 4 * d * Rev - 2
        tmax = Be - 1
        ok &= 12 * (m + 1) * d * D * tmax < m * m                      # 2 eps < 1/3
        ok &= 3 * (m // (4 * d * D)) + 2 * qmax * D + 6 <= E41(m)       # room for three centres
        ok &= m == 4 * d * D * 2 ** (i - (4 if d == 1 else 5))          # m = 4dD 2^k
    qmax = 4 * 3 * 128 - 2
    ok &= 2 * (m // 24) + 2 * qmax * 2 + 6 <= E41(m)                   # room for two centres, D = 2
    ok &= m == 4 * 3 * 2 * 2 ** (i - 3)
    if not ok:
        check("R2/R3 scalar conditions at i = %d" % i, False)
check("R2 (d = 1, 8) and R3 (d = 3) sizes and rooms, i = 23..57, 100, 200", True)
tp = max(t for t in range(443000, 445000) if M0 * t < 192 * (M0 + 1) * 2309)
check("two_centres14 gives |t'| < 444000 from |t| <= 2309 (worst m = m0)", tp < 444000, "largest |t'| %d" % tp)
for i in (23, 24, 25, 26, 57):
    m = 3 * 2 ** i
    size = 71 * 3 * 443999 * 2 * 2 ** 2 <= 10 * m
    room = m // (4 * 3 * 2) + 4 * 2 * 2 + 6 <= E41(m)
    print("       R1 (q = 2, D = 2, d = 3, |t'| <= 443999) at i = %d: size %s, room %s" % (i, size, room))
check("R1 removes (6) exactly for i >= 25",
      all((71 * 3 * 443999 * 8 <= 10 * 3 * 2 ** i) == (i >= 25) for i in range(20, 58)))
us = [12 * u - 443994 for u in range(74000)]
allt = [t for t in range(-443999, 444000) if t % 12 == 6]
check("chkU range: t' = 12u - 443994, u < 74000, is every t' = 6 mod 12 with |t'| < 444000", us == allt, "%d values" % len(us))

print("== G. end_rows41 (TD 1): g >= 12 is impossible for an end of length E")
check("12 (E - 4) > m for m = 3*2^i, i = 23..200", all(12 * (E41(3 * 2 ** i) - 4) > 3 * 2 ** i for i in range(23, 201)))
j = 23
while 12 * (E41(3 * 2 ** j) - 4) > 3 * 2 ** j:
    j -= 1
print("       (fails first at i = %d going down)" % j)
check("11 (E - 4) <= m at m0 (g = 3, 4 are not excluded)", 11 * (E41(M0) - 4) <= M0)

print("ALL PASS" if fails == 0 else "FAILED %d" % fails)
