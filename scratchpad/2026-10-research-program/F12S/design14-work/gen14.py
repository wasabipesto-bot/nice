#!/usr/bin/env python3
"""Round 14 design: our own generator for the finite part of c12_41 (base 3*2^i + 1, 23 <= i <= 57).

It mirrors, operation for operation, the checker frozen in F12S/sketch/round14/R14Chk.lean (namespace R14K, on
the label and search functions of round 13's R13K): the enumeration of the digits admitted by three-dyadic (5)
and (6) (chkJ / chkT / chkCT / lifts) and the search for a witness on each end (R13K.findHi / findLo over KMAX
pseudo-random cube positions of the window of length E = ceil(.084 m)).  For an end on which that search fails it
looks further and prints a table line

    EXS i x side p a     a cube position p and a square address a with equal labels, window E
    EXC i x side p q     two cube positions p < q with equal labels, window E
    RTS i x side p a     as EXS in the longer window E' = ceil(.116 m): the digit is RETAINED on this side
    RTC i x side p q     as EXC in the longer window E'                 (retained)
    NOWITNESS i x side   nothing found (the design stops if this occurs)

side 1 = high (cube positions p, 2 <= p <= E - 5), side 0 = low (cube positions -p, 1 <= p <= E).
Per exponent:  STAT i ...   and   PROD i ok|FAIL high [..] low [..]   (the product test of three-dyadic 4.3:
every retained high digit equals every retained low digit).
Nothing here is taken on trust by Lean: the table lines are data that the kernel re-checks.

This serves the Lean package conj12s, a Lean check of the assembly of a written proof from named hypotheses,
NOT a Lean proof of conjecture 12.

usage: gen14.py ilo ihi [KMAX]
"""
import sys
from math import gcd

KMAX = 1024
LCG_A = 6364136223846793005
LCG_C = 1442695040888963407
LCG_M = 1 << 64


def E_of(m):
    return (84 * m + 999) // 1000


def Ep_of(m):
    return (116 * m + 999) // 1000


def labC(m, x3, m2, m3, k):
    return ((m + 1) * ((x3 * (m2 * (k * (k - 1) // 2) + m * k + 1)) % m3)) // m3


def labCn(m, x3, m2, m3, n):
    return ((m + 1) * ((x3 * (m2 * (n * (n + 1) // 2) - m * n + 1)) % m3)) // m3


def labS(m, x2, m2, a):
    return ((m + 1) * ((x2 * (1 + m * a)) % m2)) // m2


def labSn(m, x2, m2, a):
    return ((m + 1) * ((x2 * max(0, m * a - 1)) % m2)) // m2


def nstep(v, z):
    return (z * max(0, LCG_M + 2 - (v * z) % LCG_M)) % LCG_M


def inv(v, M):
    """mirror of R13K.invM"""
    p2 = gcd(M, LCG_M)
    a = nstep(v, nstep(v, nstep(v, nstep(v, nstep(v, v))))) % p2
    for _ in range(9):
        if (v * a) % M == 1:
            return a
        a += p2
    return a


def find_hi(m, x2, x3, m2, m3, E, B, s, g, M, iv, kmax, seed):
    """mirror of R13K.findHi; returns (k, a, tries, seed) or (None, seed)"""
    for j in range(kmax):
        seed = (seed * LCG_A + LCG_C) % LCG_M
        k = 2 + seed % (E - 6)
        z = labC(m, x3, m2, m3, k)
        N = z if z + s < m else max(0, z - 1)
        D = max(0, N + m - B) % m
        a = (D // g * iv) % M
        if 1 <= a and a + 4 <= E and labS(m, x2, m2, a) == z:
            return k, a, j + 1, seed
    return None, seed


def find_lo(m, x2, x3, m2, m3, E, B, s, g, M, iv, kmax, seed):
    """mirror of R13K.findLo"""
    for j in range(kmax):
        seed = (seed * LCG_A + LCG_C) % LCG_M
        n = 1 + seed % E
        z = labCn(m, x3, m2, m3, n)
        N = z if z < s else max(0, z - 1)
        D = (N + B + 1) % m
        a = (D // g * iv) % M
        if 3 <= a and a + 2 <= E and labSn(m, x2, m2, a) == z:
            return n, a, j + 1, seed
    return None, seed


def cube_cube(m, x, x3, m2, m3, E, hi):
    """two cube positions of the window with equal labels: among the first 4096 positions, then (digits 2y,
    y odd prime to 3: the row d = 8, D = 3) at the reflected pairs z -+ j q D of the integer centres of
    three-dyadic section 2 for q = 2, 4, ..., 16"""
    lab = (lambda k: labC(m, x3, m2, m3, k)) if hi else (lambda n: labCn(m, x3, m2, m3, n))
    lo_, hi_ = (2, E - 5) if hi else (1, E)
    seen = {}
    for k in range(lo_, min(hi_, lo_ + 4095) + 1):
        z = lab(k)
        if z in seen:
            return seen[z], k
        seen[z] = k
    if x % 4 == 2 and x % 3 != 0:
        Z = (x // 2) ** 3
        step = m // 96
        for q in range(2, 18, 2):
            t = (q * Z + m // 2) % m - m // 2
            H = (q * Z - t) // m
            if H % 2 == 0 or t % 4 != 2:
                continue
            w = (-H * pow(t // 2, -1, m // 48)) % (m // 48)        # 2z - 1 modulo m/48
            if w % 2 == 0:
                continue
            c0 = ((w + 1) // 2) % step
            for n in range(0, 12):
                c = c0 + n * step if hi else c0 - (n + 1) * step
                for j in (1, 2, 3):
                    u, v = c - j * q * 3, c + j * q * 3
                    if hi:
                        if lo_ <= u < v <= hi_ and lab(u) == lab(v):
                            return u, v
                    else:
                        nu, nv = -v, -u
                        if lo_ <= nu < nv <= hi_ and lab(nu) == lab(nv):
                            return nu, nv
    return None


def two_part(c):
    f = 1
    while c % 2 == 0:
        f *= 2
        c //= 2
    return f


def root(c, a, fuel):
    """mirror of R13K.rootAux c a fuel 2 1"""
    pw, r = 2, 1
    for _ in range(fuel):
        if (c * (r * r * r)) % (2 * pw) != a % (2 * pw):
            r += pw
        pw *= 2
    return r


def run(i, kmax, out):
    m = 3 << i
    m2 = m * m
    m3 = m2 * m
    E = E_of(m)
    Ep = Ep_of(m)
    P2 = 1 << i
    seen = set()
    occ = 0
    tries = [0, 0]
    fails = 0
    maxhit = 0
    nroots = 0
    ncalls = 0
    hist = {}
    ret = {1: [], 0: []}
    kinds = {"EXS": 0, "EXC": 0, "RTS": 0, "RTC": 0, "NOWITNESS": 0}

    def digit(x):
        nonlocal fails, maxhit
        if x in seen:
            return
        seen.add(x)
        x2 = x * x
        x3 = x2 * x
        B = x2 // m
        s = x2 % m
        g = gcd(s, m)
        M = m // g
        iv = inv(s // g, M)
        for side in (1, 0):
            fn = find_hi if side else find_lo
            seed0 = x + (1 - side)
            w = fn(m, x2, x3, m2, m3, E, B, s, g, M, iv, kmax, seed0)
            if w[0] is not None:
                tries[1 - side] += w[2]
                maxhit = max(maxhit, w[2])
                b = min(w[2].bit_length(), 12)
                hist[b] = hist.get(b, 0) + 1
                continue
            tries[1 - side] += kmax
            fails += 1
            w = fn(m, x2, x3, m2, m3, E, B, s, g, M, iv, 20000, w[1])
            if w[0] is not None:
                kinds["EXS"] += 1
                out.append("EXS %d %d %d %d %d" % (i, x, side, w[0], w[1]))
                continue
            cc = cube_cube(m, x, x3, m2, m3, E, bool(side))
            if cc is not None:
                kinds["EXC"] += 1
                out.append("EXC %d %d %d %d %d" % (i, x, side, cc[0], cc[1]))
                continue
            w = fn(m, x2, x3, m2, m3, Ep, B, s, g, M, iv, 400000, seed0)
            if w[0] is not None:
                kinds["RTS"] += 1
                ret[side].append(x)
                out.append("RTS %d %d %d %d %d   g %d tries %d" % (i, x, side, w[0], w[1], g, w[2]))
                continue
            cc = cube_cube(m, x, x3, m2, m3, Ep, bool(side))
            if cc is not None:
                kinds["RTC"] += 1
                ret[side].append(x)
                out.append("RTC %d %d %d %d %d   g %d" % (i, x, side, cc[0], cc[1], g))
                continue
            kinds["NOWITNESS"] += 1
            out.append("NOWITNESS %d %d %d" % (i, x, side))

    def chkCT(h, c, T):
        nonlocal occ, nroots, ncalls
        ncalls += 1
        f = two_part(c)
        if T % f != 0 or (T // f) % 2 == 0 or T % gcd(3, c) != 0:
            return
        P = P2 // f
        c1 = c // f
        r = root(c1, T // f, i - 1) % P
        nroots += 1
        assert (c1 * r * r * r) % P == (T // f) % P and r % 2 == 1
        for j in range(3 * f // h + 1):
            y = r + j * P
            x = h * y
            if x < m and (c * (y * y * y)) % m == T and (h == 3 or y % 3 != 0):
                occ += 1
                digit(x)

    for h, K in ((1, 3), (2, 24), (3, 3)):
        Bd = 31 if h == 3 else 83
        for j in range(1, 2 * K):
            c = 9 * j if h == 3 else j // gcd(j, 3)
            for tau in range(0, 2 * Bd + 1):
                chkCT(h, c, (m + tau - Bd) % m)
    n5 = len(seen)
    if i <= 24:
        # mirror of R14K.chkU i 74000 0: t' = 12u - 443994, all t' = 6 mod 12 with |t'| < 444000
        for u in range(74000):
            chkCT(3, 18, (m + 12 * u - 443994) % m)
    out.append("STAT %d occ %d distinct %d list5 %d calls %d roots %d tries_hi %d tries_lo %d fails %d maxhit %d "
               "EXS %d EXC %d RTS %d RTC %d NOWITNESS %d has_m_minus_2 %d hist %s"
               % (i, occ, len(seen), n5, ncalls, nroots, tries[0], tries[1], fails, maxhit, kinds["EXS"],
                  kinds["EXC"], kinds["RTS"], kinds["RTC"], kinds["NOWITNESS"], int((m - 2) in seen),
                  sorted(hist.items())))
    ok = all(a == c for a in ret[1] for c in ret[0])
    out.append("PROD %d %s high %s low %s" % (i, "ok" if ok else "FAIL", sorted(ret[1]), sorted(ret[0])))


if __name__ == "__main__":
    ilo, ihi = int(sys.argv[1]), int(sys.argv[2])
    kmax = int(sys.argv[3]) if len(sys.argv) > 3 else KMAX
    for i in range(ilo, ihi + 1):
        out = []
        run(i, kmax, out)
        print("\n".join(out), flush=True)
