#!/usr/bin/env python3
"""Round 13 design: our own generator for the finite part of c12_40 (base 9*2^i + 1, 21 <= i <= 57).

It mirrors, operation for operation, the checker frozen in F12S/sketch/round13/R13Chk.lean (namespace R13K):
the enumeration of the digits admitted by nine-bridge (3) and (6) (chkJ / chkT / chkCT / lifts) and the search
for a witness on each end (findHi / findLo over KMAX pseudo-random cube positions of the window).  For an end on which that search
fails it looks for a witness further out and prints an exception-table line

    EXC i x side kind p q      side 1 = high, 0 = low; kind 0 = cube position p, square address q;
                               kind 1 = two cube positions p < q

Per exponent it prints   STAT i occurrences distinct tested hasm3 tries_hi tries_lo fails maxhit roots
Nothing here is taken on trust by Lean: the table lines are data that the kernel re-checks.

usage: gen13.py ilo ihi [KMAX]
"""
import sys
from math import gcd

KMAX = 1024


def E_of(m):
    return (111 * m + 1249) // 1250


def labC(m, x3, m2, m3, k):
    return ((m + 1) * ((x3 * (m2 * (k * (k - 1) // 2) + m * k + 1)) % m3)) // m3


def labCn(m, x3, m2, m3, n):
    return ((m + 1) * ((x3 * (m2 * (n * (n + 1) // 2) - m * n + 1)) % m3)) // m3


def labS(m, x2, m2, a):
    return ((m + 1) * ((x2 * (1 + m * a)) % m2)) // m2


def labSn(m, x2, m2, a):
    return ((m + 1) * ((x2 * max(0, m * a - 1)) % m2)) // m2


LCG_A = 6364136223846793005
LCG_C = 1442695040888963407
LCG_M = 1 << 64


def nstep(v, z):
    """mirror of R13K.nstep (Nat.sub is truncated subtraction; the argument is never negative here)"""
    return (z * max(0, LCG_M + 2 - (v * z) % LCG_M)) % LCG_M


def inv(v, M):
    """mirror of R13K.invM: Newton modulo 2^64 from z = v, five steps, reduced modulo the 2-part p2 of M,
    then at most nine trials a, a + p2, ...; the tenth value is returned untested"""
    p2 = gcd(M, LCG_M)
    a = nstep(v, nstep(v, nstep(v, nstep(v, nstep(v, v))))) % p2
    for _ in range(9):
        if (v * a) % M == 1:
            return a
        a += p2
    return a


def find_hi(m, x2, x3, m2, m3, E, B, s, g, M, iv, kmax, seed):
    """mirror of R13K.findHi: positions k = 2 + seed % (E - 6), seed stepped by the 64-bit LCG.
    returns (k, a, tries, seed_after) or (None, seed_after)"""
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
    """mirror of R13K.findLo: positions n = 1 + seed % E"""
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
    """a pair of cube positions with equal labels: first among the first 4096 positions, then near the
    reflection centres of nine-bridge section 3 / section 4 (integer centres at q = 2, half-integer at q = 1)"""
    lab = (lambda k: labC(m, x3, m2, m3, k)) if hi else (lambda n: labCn(m, x3, m2, m3, n))
    lo_, hi_ = (2, E - 5) if hi else (1, E)
    seen = {}
    for k in range(lo_, min(hi_, lo_ + 4095) + 1):
        z = lab(k)
        if z in seen:
            return seen[z], k
        seen[z] = k
    if x % 2 == 0 and x % 4 != 0 and x % 3 != 0:
        Z = (x // 2) ** 3
        M = m // 72
        sgn = 1 if hi else -1
        for q in (1, 2):
            t = (q * Z + m // 2) % m - m // 2
            H = (q * Z - t) // m
            if q == 2 and H % 2 == 0:
                continue
            if q == 1:
                if gcd(abs(t), M) != 1:
                    continue
                # half-integer centre z + 1/2 with t z + H = 0 mod M
                c0 = (-H * pow(t, -1, M)) % M
                step = M
            else:
                if t % 4 != 2 % 4 and (-t) % 4 != 2:
                    continue
                # integer centre: t (2z - 1) + 2H = 0 mod M, i.e. (t/2)(2z - 1) + H = 0 mod M/2
                th = t // 2
                if gcd(abs(th), M // 2) != 1:
                    continue
                w = (-H * pow(th, -1, M // 2)) % (M // 2)      # w = 2z - 1 mod M/2, odd
                if w % 2 == 0:
                    w += M // 2
                    if w % 2 == 0:
                        continue
                c0 = ((w + 1) // 2) % (M // 4)
                step = M // 4
            for nstep in range(0, 60):
                c = sgn * (c0 + nstep * step) if hi else -(((-c0) % step) + nstep * step)
                for j in ((1, 3, 5) if q == 1 else (1, 2, 3)):
                    if q == 1:
                        u, v = c + (1 - j * 9) // 2, c + (1 + j * 9) // 2
                    else:
                        u, v = c - j * 18, c + j * 18
                    if hi:
                        if not (lo_ <= u < v <= hi_):
                            continue
                        if labC(m, x3, m2, m3, u) == labC(m, x3, m2, m3, v):
                            return u, v
                    else:
                        nu, nv = -v, -u
                        if not (lo_ <= nu < nv <= hi_):
                            continue
                        if labCn(m, x3, m2, m3, nu) == labCn(m, x3, m2, m3, nv):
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
    m = 9 << i
    m2 = m * m
    m3 = m2 * m
    E = E_of(m)
    P2 = 1 << i
    seen = set()
    occ = 0
    tries = [0, 0]
    fails = 0
    maxhit = 0
    nroots = 0
    hist = {}

    def digit(x):
        nonlocal fails, maxhit
        if x in seen:
            return
        seen.add(x)
        if x + 3 == m:
            return
        x2 = x * x
        x3 = x2 * x
        B = x2 // m
        s = x2 % m
        g = gcd(s, m)
        M = m // g
        iv = inv(s // g, M)
        for side in (1, 0):
            fn = find_hi if side else find_lo
            w = fn(m, x2, x3, m2, m3, E, B, s, g, M, iv, kmax, x + (1 - side))
            if w[0] is not None:
                tries[1 - side] += w[2]
                maxhit = max(maxhit, w[2])
                b = min(w[2].bit_length(), 12)
                hist[b] = hist.get(b, 0) + 1
                continue
            tries[1 - side] += kmax
            fails += 1
            # further out along the same sequence (20000 more positions), then cube-cube
            w = fn(m, x2, x3, m2, m3, E, B, s, g, M, iv, 20000, w[1])
            if w[0] is not None:
                out.append("EXC %d %d %d 0 %d %d" % (i, x, side, w[0], w[1]))
                continue
            cc = cube_cube(m, x, x3, m2, m3, E, bool(side))
            if cc is not None:
                out.append("EXC %d %d %d 1 %d %d" % (i, x, side, cc[0], cc[1]))
            else:
                out.append("NOWITNESS %d %d %d" % (i, x, side))

    def chkCT(h, c, T):
        nonlocal occ, nroots
        f = two_part(c)
        if T % f != 0 or (T // f) % 2 == 0 or T % gcd(9, c) != 0:
            return
        P = P2 // f
        c1 = c // f
        a = (T // f) % P
        r = root(c1, T // f, i - 1) % P
        nroots += 1
        assert (c1 * r * r * r) % P == a % P and r % 2 == 1
        for j in range(9 * f // h + 1):
            y = r + j * P
            x = h * y
            if x < m and (c * (y * y * y)) % m == T and (h == 3 or y % 3 != 0):
                occ += 1
                digit(x)

    def chkT(h, c, Bd, lo, n):
        for tau in range(lo, lo + n):
            chkCT(h, c, (m + tau - Bd) % m)

    for h, K in ((1, 9), (2, 72), (3, 9)):
        Kd = 1 if h == 3 else 9
        Bd = 49 if h == 3 else 178
        for j in range(1, 2 * K):
            N = j // gcd(j, Kd)
            chkT(h, 3 * N if h == 3 else N, Bd, 0, 2 * Bd + 1)
    n3 = len(seen)
    if i <= 26:
        # mirror of R13K.chkU i 210166 0: t' = 12u - 1260990, all t' = 6 mod 12 with |t'| < 1261000
        for u in range(210166):
            chkCT(3, 6, (m + 12 * u - 1260990) % m)
    out.append("STAT %d occ %d distinct %d list3 %d tested %d hasm3 %d tries_hi %d tries_lo %d fails %d maxhit %d roots %d hist %s"
               % (i, occ, len(seen), n3, len(seen) - 1, int((m - 3) in seen), tries[0], tries[1], fails, maxhit,
                  nroots, sorted(hist.items())))


if __name__ == "__main__":
    ilo, ihi = int(sys.argv[1]), int(sys.argv[2])
    kmax = int(sys.argv[3]) if len(sys.argv) > 3 else KMAX
    for i in range(ilo, ihi + 1):
        out = []
        run(i, kmax, out)
        print("\n".join(out), flush=True)
