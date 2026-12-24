#!/usr/bin/env python3
"""Round 13 design: every chain of constants of the analytic part of c12_40 (nine-bridge sections 2 and 3),
recomputed from the frozen statements alone, at the smallest modulus m0 = 9*2^21 and for every exponent
21..57 where the quantity is an integer one.  Exact rationals; square roots are enclosed by integer square
roots (lower and upper bounds), never by floating point.  It prints PASS/FAIL lines and the tightest margins.

Assumes only: m = 9*2^i, E = ceil(.0888 m) = (111 m + 1249)//1250, T = (E - 5)//2, b = m + 1, and the tables
of the design (k0, last, gamma, u_k, K, g, c_g, the bounds 178/49, 6000/17500, 1261000).
"""
from fractions import Fraction as Fr
from math import isqrt

ok = True


def check(name, cond, detail=""):
    global ok
    ok = ok and bool(cond)
    print(("PASS " if cond else "FAIL ") + name + ("   " + detail if detail else ""))


def sqrt_lo(q, prec=10**30):
    """a rational lower bound of sqrt(q)"""
    q = Fr(q)
    return Fr(isqrt(q.numerator * prec * prec // q.denominator), prec)


def sqrt_hi(q, prec=10**30):
    return sqrt_lo(q, prec) + Fr(1, prec)


U = {9: Fr(442, 10000), 10: Fr(31251, 10**6), 11: Fr(221, 10000), 12: Fr(15626, 10**6), 13: Fr(11049, 10**6),
     14: Fr(7814, 10**6), 15: Fr(5527, 10**6), 16: Fr(3913, 10**6), 17: Fr(2780, 10**6), 18: Fr(2001, 10**6)}
ROWS = {1: dict(k0=9, last=14, gam=Fr(442, 10000), K=9, g=1, cg=3, D=9, R=512, B3=178, B4=6000, rodd=9, reven=384),
        8: dict(k0=9, last=17, gam=Fr(442, 10000), K=72, g=4, cg=1, D=9, R=512, B3=178, B4=6000, rodd=9, reven=384),
        9: dict(k0=11, last=17, gam=Fr(221, 10000), K=9, g=9, cg=1, D=1, R=2048, B3=49, B4=17500, rodd=1, reven=1024)}
PI_LO = Fr(314159265358979, 10**14)
PI_HI = Fr(314159265358980, 10**14)


def EE(m):
    return (111 * m + 1249) // 1250


def main():
    m0 = 9 * 2**21
    # --- T >= .04439 m for every exponent (exact) --------------------------------------------------------
    worst = None
    for i in range(21, 58):
        m = 9 * 2**i
        E = EE(m)
        T = (E - 5) // 2
        r = Fr(T, m)
        worst = r if worst is None or r < worst else worst
        assert 100000 * T >= 4439 * m, i
        assert 2 * T + 5 <= E and 8 <= E
    check("T >= .04439 m, 2T + 5 <= E, E >= 8 for i = 21..57", True, "min T/m = %.8f (at i = 21)" % float(worst))
    # for general i >= 21 the proof is: E >= .0888 m, T >= (E - 6)/2 >= .0444 m - 3 >= .04439 m iff m >= 300000
    check("general: .0444 m - 3 >= .04439 m at m0", Fr(444, 10000) * m0 - 3 >= Fr(4439, 100000) * m0)

    tl = Fr(4439, 100000)          # T/m lower bound used below
    beta_hi = 1 + Fr(1, m0)        # b/m <= 1 + 1/m0
    # --- A1: |U| < u_k whenever r >= 2^k (k0 <= k <= last + 1) -----------------------------------------------
    tight = []
    for d, R in ROWS.items():
        for k in range(R["k0"], R["last"] + 2):
            T = tl * m0                      # worst case: smallest T
            r = 2**k
            # (1 + r^2/(4T^2))/sqrt(r) at r = 2^k, the maximum over 2^k <= r <= T (decreasing while r^2 < 4T^2/3)
            b1 = (1 + Fr(r * r) / (4 * T * T)) / sqrt_lo(r)
            # sqrt(r)/T for r >= T, r <= m/d
            b2 = sqrt_hi(Fr(m0, d)) / T
            marg = min(U[k] - b1, U[k] - b2)
            tight.append((float(marg / U[k]), d, k))
            if not (b1 < U[k] and b2 < U[k]):
                check("A1 row %d k %d" % (d, k), False, "%s %s %s" % (float(b1), float(b2), float(U[k])))
    tight.sort()
    check("A1 u-bounds, all rows, k0 <= k <= last + 1 (worst case m = m0, T = .04439 m)", all(t[0] > 0 for t in tight),
          "tightest relative margin %.2e at row d = %d, k = %d" % tight[0])
    # monotonicity in m: b1 decreases in T; b2 = sqrt(m/d)/T <= 1/(.04439 sqrt(m d)) decreases in m
    check("A1 u decreasing: u_9 > u_10 > ... > u_18 > 0", all(U[k] > U[k + 1] for k in range(9, 18)) and U[18] > 0)

    # --- A2: the cost of the nested subgroups -----------------------------------------------------------------
    for d, R in ROWS.items():
        T = tl * m0
        tot = 2 * beta_hi * m0 / T - Fr(1, 2)          # 2b/T - 1/2
        cost = 0
        for k in range(R["k0"], R["last"] + 1):
            Mk = 2 * R["cg"] * (R["g"] + Fr(R["K"] * 2**k) / T) * beta_hi - Fr(1, 2)
            assert Mk > 0
            cost += (U[k] - U[k + 1]) * Mk
        cost += U[R["last"] + 1] * tot
        eb = Fr(8, (m0 + 1)**3)
        check("A2 cost row d = %d" % d, cost + eb < Fr(1, 2),
              "cost %.6f (text: below %s), 2b/T - 1/2 = %.4f, margin to 1/2: %.4f"
              % (float(cost), {1: ".467", 8: ".465", 9: ".448"}[d], float(tot), float(Fr(1, 2) - cost - eb)))
        # divisibility needed by seg_cert13: K 2^k | m and g | K 2^k, for the smallest exponent
        for k in range(R["k0"], R["last"] + 1):
            assert m0 % (R["K"] * 2**k) == 0 and (R["K"] * 2**k) % R["g"] == 0, (d, k)
    check("A2 subgroup indices K*2^k divide m0 = 9*2^21 and are multiples of g (all rows, all k)", True)

    # --- A2 as FROZEN (`cost13`): the same costs WITHOUT the two terms -1/2 (the frozen masses of M5 keep the
    # zero frequency), at the worst case m = m0, T = .04439 m0, and at two larger pairs (the expression decreases
    # in T, and with T = .04439 m it decreases in m) ---------------------------------------------------------
    for d, R in ROWS.items():
        vals = []
        for (mm, TT) in ((Fr(m0), tl * m0), (Fr(m0), tl * m0 * 2), (Fr(9 * 2**57), tl * 9 * 2**57)):
            c = 0
            for k in range(R["k0"], R["last"] + 1):
                c += (U[k] - U[k + 1]) * (2 * R["cg"] * (R["g"] + Fr(R["K"] * 2**k) / TT) * ((mm + 1) / mm))
            c += U[R["last"] + 1] * (2 * (mm + 1) / TT) + Fr(8) / (mm + 1)**3
            vals.append(c)
        check("A2 frozen cost13, row d = %d" % d, vals[0] < Fr(1, 2) and vals[1] <= vals[0] and vals[2] <= vals[0],
              "worst case %.6f, margin to 1/2: %.6f; at T doubled %.6f; at m = 9*2^57 %.6f"
              % (float(vals[0]), float(Fr(1, 2) - vals[0]), float(vals[1]), float(vals[2])))

    # --- A3 / A4: the inversion ---------------------------------------------------------------------------------
    for d, R in ROWS.items():
        for name, r, bound, mult in (("odd", R["rodd"], R["B3"], 1), ("even", R["reven"], R["B4"], 2)):
            T = tl * m0
            sg = sqrt_lo(R["gam"])
            r34 = sqrt_hi(sqrt_hi(Fr(r)**3))            # r^(3/4) upper bound
            theta = r34 / (2 * T * sg)                  # from sin(pi theta) >= 2 theta
            c1 = theta < Fr(1, 1000)
            # sin(pi t) >= 3.14 t for 0 <= t <= .001: pi t (1 - (pi t)^2/6) >= 3.14 t
            c2 = PI_LO * (1 - (PI_HI * Fr(1, 1000))**2 / 6) >= Fr(314, 100)
            mtheta = r34 / (Fr(314, 100) * tl * sg)     # m theta <= r^(3/4)/(3.14 * .04439 * sqrt(gamma))
            c3 = mult * mtheta < bound + (1 if mult == 1 else 0)   # odd: |t| <= bound (integer); even: |t| < bound
            check("A3/A4 row d = %d, %s r <= %d" % (d, name, r), c1 and c2 and c3,
                  "theta <= %.6f, %d*m*theta <= %.2f (bound %d)" % (float(theta), mult, float(mult * mtheta), bound))
    # r < R and r | m/d: the largest even r below R is 384 (d = 1, 8) and 1024 (d = 9); odd r is at most 9 resp. 1
    for d, R in ROWS.items():
        md = m0 // d
        divs = [r for r in range(1, R["R"]) if md % r == 0]
        check("divisors of m/d below %d, row d = %d" % (R["R"], d),
              max(r for r in divs if r % 2 == 0) == R["reven"] and max(r for r in divs if r % 2 == 1) == R["rodd"],
              "largest even %d, largest odd %d" % (max(r for r in divs if r % 2 == 0), max(r for r in divs if r % 2 == 1)))

    # --- A5: three centres (d = 1, 8), every exponent --------------------------------------------------------
    worst_room = None
    worst_size = None
    for i in range(21, 58):
        m = 9 * 2**i
        E = EE(m)
        for d in (1, 8):
            D = 9
            qmax = 1536 * d                              # q <= 1536 d  (q = 2N < 4 d r, r <= 384)
            P = m // (4 * d * D)
            assert m == 4 * d * D * P
            room = (E - 6) - (3 * P + 2 * qmax * D)
            size = m * m - 324 * (m + 1) * d * 5999      # 18 * |drift| < 2 m^3, drift = 4 (m+1) m D d t, |t| <= 5999
            worst_room = room if worst_room is None else min(worst_room, room)
            worst_size = Fr(size, m * m) if worst_size is None else min(worst_size, Fr(size, m * m))
            assert room >= 0 and size > 0, (i, d)
    check("A5 room 3P + 2qD <= E - 6 and size 18|drift| < 2m^3, d = 1, 8, i = 21..57", True,
          "least room %d positions, least relative size margin %.3f (both at i = 21)" % (worst_room, float(worst_size)))
    # q bound: q = 2N, N < 2 d r, r <= 384
    check("A5 q <= 1536 d from N < 2 d r, r <= 384", 2 * (2 * 384) == 1536)
    # exact denominator nine: m | X P^2 would need 9 | Z
    for i in (21, 22, 57):
        m = 9 * 2**i
        for d in (1, 8):
            P = m // (36 * d)
            for Z in (1, 5, 7, 11, 13, 6001):
                assert (d * Z * P * P) % m != 0, (i, d, Z)
    check("A5 exact denominator: m does not divide d Z P^2 for 3 not dividing Z (instances)", True)

    # --- A6: two centres (d = 9) ---------------------------------------------------------------------------------
    worst6 = 0
    for i in range(21, 58):
        m = 9 * 2**i
        E = EE(m)
        qmax = 36864                                     # q = 2N < 4*9*1024
        J = m // 18
        assert 18 * J == m and J % 2 == 0
        assert J + 2 * qmax + (m // 36) <= E - 6         # a centre in an interval of length P = m/36, then z, z + J
        tb = Fr(72 * (m + 1) * 17499, m)                 # |2Z - mH'| < 2*4(m+1)m*9|t| / m^2 ... = 72 (m+1)|t|/m
        worst6 = max(worst6, tb)
        assert tb < 1261000
    check("A6 |t'| < 1261000 and room, i = 21..57", True, "largest bound %.2f" % float(worst6))

    # --- A7: the short reflection (d = 9, i >= 27) ---------------------------------------------------------------
    for i in range(21, 58):
        m = 9 * 2**i
        E = EE(m)
        size_ok = 71 * 9 * 1260999 * 2 * 4 <= 10 * m
        room_ok = m // (4 * 9 * 2) + 4 * 2 * 2 + 6 <= E
        assert room_ok
        assert size_ok == (i >= 27), i
    check("A7 size 71*d*|t'|*q*D^2 <= 10 m holds exactly for i >= 27 (fails for i <= 26), room for all i", True)

    # --- F: the final sum of lengths, every exponent ---------------------------------------------------------------
    worstF = None
    for i in range(21, 58):
        m = 9 * 2**i
        E = EE(m)
        L = (m + 1 + 4) // 5
        a = L - ((E - 1) + (m // 9 + 4))
        bb = L - 2 * (E - 1)
        worstF = min(a, bb) if worstF is None else min(worstF, a, bb)
        assert a > 0 and bb > 0
    check("F (E - 1) + (m/9 + 4) < L and 2(E - 1) < L, i = 21..57", True, "least slack %d (i = 21)" % worstF)
    print("ALL PASS" if ok else "SOME FAIL")


if __name__ == "__main__":
    main()
