#!/usr/bin/env python3
"""Round 14 design, sanity tests by brute force at small exponents of the statements that are number theory of
m = 3*2^i (F12S/sketch/round14): N1 (rows), the grid facts behind A1c / A5 / A6 / A7, S3 (the enumeration of
R14K.chkCT finds every solution), S5 (the loops cover the necessary list).

  (a) rows       i = 5 .. 12: every digit 1 <= x < m that 4 and 6 do not divide is in exactly one row, with
                 gcd(m, x^2) = g, x^3 = d Z, Z odd, 3 not dividing Z for d = 1, 8; the others have g >= 12.
  (b) grid       i = 6 .. 9, every 1 <= h < 2m, several Z of each row: the reduced fractions of h d/m and
                 h X/m have the same denominator r and numerators N, N Z (A5); r odd: h = j m/K, 1 <= j < 2K,
                 N = Ng14 d j, r <= 3 (r = 1 for d = 3), gcd(N Z, r) = 1 (A6); r even: r | m/d, N odd,
                 gcd(N Z, r) = 1, 2NZ is not an odd multiple of m (A7); outside the subgroup of k the
                 denominator is at least 2^(k+1) (A1c).
  (c) chkCT      i = 7 .. 11: for every pair (h, c) of the loops and EVERY residue T, the set of y found by the
                 mirror of R14K.chkCT (2-part, checked cube root, lifts j <= floor(3f/h)) is the set of all odd y
                 with h y < m, c y^3 = T mod m (and 3 not dividing y unless h = 3).
  (d) cover      i = 8 .. 11: every digit of a row that satisfies the first alternative of Nec14 is reached by
                 the loops of fin_of_runs14 (chkJ ranges, c, B, fuel as frozen); the second alternative with the
                 constant scaled down (|t'| < 1200, t' = 12u - 1194, u < 200: at these exponents the frozen
                 444000 exceeds m, where the checker's truncated subtraction would not be the residue; the
                 frozen constant itself is checked in chain14.py, F).

This is a test of statements of the Lean package conj12s, which is a Lean check of the assembly of a written
proof from named hypotheses and NOT a Lean proof of conjecture 12.
"""
import sys
from math import gcd
from fractions import Fraction as Fr

res = []


def report(name, ok, detail=""):
    res.append(ok)
    print(("PASS " if ok else "FAIL ") + name + ("   " + detail if detail else ""))
    sys.stdout.flush()


GD = {1: 1, 8: 4, 3: 3}
KG = {1: 3, 8: 24, 3: 3}
BODD = {1: 83, 8: 83, 3: 31}
HROW = {1: 1, 8: 2, 3: 3}


def Ng(d, j):
    return j if d == 3 else j // gcd(j, 3)


def Zrow(d, y):
    return 9 * y ** 3 if d == 3 else y ** 3


def row_of(x):
    if x % 4 == 0 or x % 6 == 0:
        return None
    if x % 2 == 1:
        return (3, x // 3) if x % 3 == 0 else (1, x)
    return (8, x // 2)


# ---------------------------------------------------------------- (a)
n = bad = nex = 0
for i in range(5, 13):
    m = 3 * 2 ** i
    for x in range(1, m):
        r = row_of(x)
        g = gcd(m, x * x)
        if r is None:
            nex += 1
            bad += g < 12
            continue
        d, y = r
        Z = Zrow(d, y)
        ok = (y % 2 == 1 and g == GD[d] and x ** 3 == d * Z and Z % 2 == 1 and (d == 3 or Z % 3 != 0)
              and x == HROW[d] * y and (d == 3 or y % 3 != 0))
        n += 1
        bad += not ok
report("(a) rows: Row41, gd14, Zrow41 on every digit, i = 5..12", bad == 0,
       "%d digits in a row, %d excluded (all with g >= 12), %d wrong" % (n, nex, bad))

# ---------------------------------------------------------------- (b)
n = bad = 0
for i in range(6, 10):
    m = 3 * 2 ** i
    for d in (1, 8, 3):
        K = KG[d]
        for y in (1, 5, 7, 11, 3, 9, 15):
            if d != 3 and y % 3 == 0:
                continue
            Z = Zrow(d, y)
            X = d * Z
            for h in range(1, 2 * m):
                f1 = Fr(h * d, m)
                f2 = Fr(h * X, m)
                N, r = f1.numerator, f1.denominator
                ok = f2.denominator == r and f2.numerator == N * Z and gcd(N * Z, r) == 1
                if r % 2 == 1:
                    ok &= (h * K) % m == 0
                    j = h * K // m
                    ok &= 1 <= j < 2 * K and Ng(d, j) == N and r <= 3 and (d != 3 or r == 1)
                else:
                    ok &= (m // d) % r == 0 and N % 2 == 1 and (2 * N * Z) % m != 0
                for k in range(0, i - 3):
                    sub = m // (K * 2 ** k)
                    assert sub * K * 2 ** k == m
                    if h % sub != 0:
                        ok &= 2 ** (k + 1) <= r
                n += 1
                bad += not ok
report("(b) grid: the reduced data of a frequency (A1c, A5, A6, A7), i = 6..9", bad == 0, "%d cases, %d wrong" % (n, bad))


# ---------------------------------------------------------------- (c)
def two_part(c):
    f = 1
    while c % 2 == 0:
        f *= 2
        c //= 2
    return f


def root(c, a, fuel):
    pw, r = 2, 1
    for _ in range(fuel):
        if (c * (r * r * r)) % (2 * pw) != a % (2 * pw):
            r += pw
        pw *= 2
    return r


def chkCT(i, h, c, T):
    """mirror of R14K.chkCT: the list of y that reach endsOK, or None if the root check fails (never)"""
    m = 3 << i
    f = two_part(c)
    if T % f != 0 or (T // f) % 2 == 0 or T % gcd(3, c) != 0:
        return []
    P = (1 << i) // f
    c1 = c // f
    r = root(c1, T // f, i - 1) % P
    if (c1 * r * r * r) % P != (T // f) % P or r % 2 != 1:
        return None
    out = []
    for j in range(3 * f // h + 1):
        y = r + j * P
        if h * y < m and (c * y * y * y) % m == T and (h == 3 or y % 3 != 0):
            out.append(y)
    return out


PAIRS = sorted({(1, j // gcd(j, 3)) for j in range(1, 6)} | {(2, j // gcd(j, 3)) for j in range(1, 48)}
               | {(3, 9 * j) for j in range(1, 6)} | {(3, 18)})
n = bad = rootfail = 0
for i in range(7, 12):
    m = 3 << i
    for h, c in PAIRS:
        brute = {}
        for y in range(1, (m + h - 1) // h, 2):
            if h * y < m and (h == 3 or y % 3 != 0):
                brute.setdefault((c * y ** 3) % m, []).append(y)
        for T in range(m):
            got = chkCT(i, h, c, T)
            if got is None:
                rootfail += 1
                continue
            n += 1
            bad += sorted(got) != brute.get(T, [])
report("(c) chkCT: the enumeration is exactly the set of solutions, every residue T, i = 7..11",
       bad == 0 and rootfail == 0, "%d (h, c, T), %d wrong, %d root checks failed, %d pairs (h, c)" % (n, bad, rootfail, len(PAIRS)))

# ---------------------------------------------------------------- (d)
n = bad = n6 = bad6 = 0
for i in range(8, 12):
    m = 3 << i
    reached = set()
    for h, d in ((1, 1), (2, 8), (3, 3)):
        B = BODD[d]
        for j in range(1, 2 * KG[d]):
            c = 9 * j if h == 3 else j // gcd(j, 3)
            for tau in range(2 * B + 1):
                for y in chkCT(i, h, c, (m + tau - B) % m):
                    reached.add(h * y)
    reached6 = set()
    for u in range(200):
        for y in chkCT(i, 3, 18, (m + 12 * u - 1194) % m):
            reached6.add(3 * y)
    for x in range(1, m):
        r = row_of(x)
        if r is None:
            continue
        d, y = r
        Z = Zrow(d, y)
        nec = any((Ng(d, j) * Z - t) % m == 0 for j in range(1, 2 * KG[d]) for t in range(-BODD[d], BODD[d] + 1))
        if nec:
            n += 1
            bad += x not in reached
        if d == 3 and m > 1200:
            nec6 = any((2 * Z - t) % m == 0 for t in range(-1198, 1200, 4))
            if nec6:
                n6 += 1
                bad6 += x not in reached6
report("(d) cover: Nec14 (first alternative) is reached by the loops, i = 8..11", bad == 0, "%d digits, %d missed" % (n, bad))
report("(d) cover: Nec14 (second alternative, scaled constant) is reached by the loop over u, i = 9..11", bad6 == 0,
       "%d digits, %d missed" % (n6, bad6))

print("ALL PASS" if all(res) else "FAILED %d" % res.count(False))
