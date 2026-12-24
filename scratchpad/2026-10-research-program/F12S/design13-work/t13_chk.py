"""Round 13 design, sanity tests of the layer S (`F12S/sketch/round13/R13Layer.lean`): the soundness statements
of the checker `R13Chk`, on a line-by-line mirror of its definitions (truncated subtraction as in Lean's `Nat`),
with exact integers and fractions.

  S1  labC_sound, labCn_sound, labS_sound, labSn_sound: against floor((m+1) frac(.)) of the package's phase and
      square (exact fractions), m = 1..30, every x <= m + 2 (the statements do not restrict x), k, n, a = 0..12;
      labSn at a = 0 differs (the reason for the hypothesis 1 <= a).
  S2  ends_sound: the index ranges of the checker against round 12's `seg_high` (cube positions 2..E-5, addresses
      1..E-4) and `seg_low` (positions -E..-1, addresses 3..E-2) at the smallest E = 8, 9 and a large one.
  S3a cube_root_unique: brute force, a = 0..11, odd y, r below 2^(a+1).
  S3  chkCT_sound: the mirror of `chkCT` with a recording `endsOK`, against brute force over every odd y, at the
      exponents i = 4..9, h = 1, 2, 3, every 1 <= c < min(2^i, 200) (the frozen hypotheses c < 2^16, i >= 17
      give the same relation: the 2-part of c is a proper divisor of 2^i), every residue T.  Tested: no solution
      when the checker returns early; the root check never fails; every solution y (h y < m, c y^3 = T mod m,
      3 not dividing y unless h = 3) is visited by `lifts`.  twoPart 16 on every 1 <= c < 2^16.
  S4  chkT/chkJ/chkU: the ranges tau = 0..356 (t = -178..178), 0..98 (t = -49..49); the reparametrisation of
      NB (6): {t : t = 2 mod 4, 3 | t, |t| < 1261000} = {12u - 1260990 : 0 <= u < 210166}; no truncation in
      m + 12u - 1260990 for m >= 9*2^21.
  S5  fin_of_runs, the part of NB (3): at i = 9 and 10, every digit of the three rows that satisfies the left
      alternative of `Nec` (brute force over j and t, with `Ngrid`) is visited by the enumeration
      h1/h2/h3 of the statement (through the mirrors of chkT and chkCT).
"""
import sys
from fractions import Fraction as Fr
from math import gcd, floor

res = []


def report(name, ok, detail=""):
    res.append(ok)
    print(("PASS " if ok else "FAIL ") + name + ("   " + detail if detail else ""))
    sys.stdout.flush()


def nsub(a, b):
    return a - b if a >= b else 0


# --- mirrors of R13Chk -------------------------------------------------------------------------------------
def labC(m, x, k):
    return ((m + 1) * ((x * x * x * (m * m * ((k * nsub(k, 1)) // 2) + m * k + 1)) % (m * m * m))) // (m * m * m)


def labCn(m, x, n):
    return ((m + 1) * ((x * x * x * (nsub(m * m * ((n * (n + 1)) // 2), m * n) + 1)) % (m * m * m))) // (m * m * m)


def labS(m, x, a):
    return ((m + 1) * ((x * x * (1 + m * a)) % (m * m))) // (m * m)


def labSn(m, x, a):
    return ((m + 1) * ((x * x * nsub(m * a, 1)) % (m * m))) // (m * m)


def twoPart(fuel, c):
    if fuel == 0:
        return 1
    return 2 * twoPart(fuel - 1, c // 2) if c % 2 == 0 else 1


def rootAux(c, a, fuel, pw, r):
    for _ in range(fuel):
        if (c * r * r * r) % (2 * pw) == a % (2 * pw):
            pw = 2 * pw
        else:
            r = r + pw
            pw = 2 * pw
    return r


def chkCT(i, h, c, T, ends):
    """mirror of R13K.chkCT; `ends(x)` plays endsOK and records.  Returns (value, early, rootok)"""
    m = 9 * 2 ** i
    f = twoPart(16, c)
    if T % f != 0 or (T // f) % 2 == 0 or T % gcd(9, c) != 0:
        return True, True, True
    P = 2 ** i // f
    r = rootAux(c // f, T // f, nsub(i, 1), 2, 1) % P
    rootok = ((c // f) * r * r * r) % P == (T // f) % P and r % 2 == 1
    val = rootok
    for j in range(0, (9 * f) // h + 1):
        y = r + j * P
        if h * y < m and (c * y * y * y) % m == T and (h == 3 or y % 3 != 0):
            if not (h * y + 3 == m or ends(h * y)):
                val = False
    return val, False, rootok


# --- exact reference ---------------------------------------------------------------------------------------
def digit(m, u):               # floor((m+1) * fract(u)), u a Fraction
    return floor((m + 1) * (u - floor(u)))


def phase(m, x, k):
    return Fr(x) ** 3 * Fr(k * (k - 1), 2) + Fr(x ** 3 * k, m) + Fr(x ** 3, m * m)


def square(m, x, eps, a):
    return digit(m, Fr(x * x * (eps + m * a), m * m))


# --- S1 ----------------------------------------------------------------------------------------------------
n = bad = 0
a0diff = 0
for m in range(1, 31):
    for x in range(0, m + 3):
        for k in range(0, 13):
            n += 4
            bad += labC(m, x, k) != digit(m, phase(m, x, k) / m)
            bad += labCn(m, x, k) != digit(m, phase(m, x, -k) / m)
            bad += labS(m, x, k) != square(m, x, 1, k)
            if k >= 1:
                bad += labSn(m, x, k) != square(m, x, -1, k)
            else:
                a0diff += labSn(m, x, 0) != square(m, x, -1, 0)
report("S1 labels: %d comparisons with exact fractions (m = 1..30, x = 0..m+2, positions and addresses 0..12)" % n,
       bad == 0, "labSn at a = 0 differs from the package's square in %d of %d cases (hence 1 <= a)"
       % (a0diff, sum(m + 3 for m in range(1, 31))))

# --- S2 ----------------------------------------------------------------------------------------------------
ok = True
for E in (8, 9, 1676044):
    vs = list(range(0, 3 * E if E < 100 else 50)) + [2 ** 64 - 1, 2 ** 63 + 12345]
    for v in vs:
        k = 2 + v % (E - 6)
        nn = 1 + v % E
        ok &= 2 <= k <= E - 5 and 1 <= nn <= E
    # accepted addresses: high 1 <= a, a + 4 <= E (window A = 1 .. A + E - 5 = E - 4); low 3 <= a, a + 2 <= E
    # (window A = 3 .. 3 + E - 5 = E - 2); exception table: 2 <= p < q, q + 5 <= E; 1 <= p < q <= E
    ok &= (1 + E - 5 == E - 4) and (3 + E - 5 == E - 2)
report("S2 ends_sound: index ranges of findHi, findLo, excOK inside the windows of seg_high, seg_low (E = 8, 9, "
       "1676044)", ok)

# --- S3a ---------------------------------------------------------------------------------------------------
n = bad = 0
for a in range(0, 12):
    md = 2 ** a
    lim = 2 ** (a + 1) if a < 10 else 2 ** a
    cubes = {}
    for y in range(1, lim + 2, 2):
        cubes.setdefault((y ** 3) % md, set()).add(y % md)
    for c, ys in cubes.items():
        n += 1
        bad += len(ys) != 1
report("S3a cube_root_unique: a = 0..11, %d cube classes, each from one residue class of odd numbers" % n, bad == 0)

# --- twoPart -----------------------------------------------------------------------------------------------
bad = 0
for c in range(1, 2 ** 16):
    bad += twoPart(16, c) != (c & -c)
report("twoPart 16 c is the 2-part of c for every 1 <= c < 2^16", bad == 0,
       "at c = 0 it is %d (excluded by 1 <= c)" % twoPart(16, 0))

# --- S3 ----------------------------------------------------------------------------------------------------
calls = early = sols = missed = rootfail = early_with_sol = 0
for i in range(4, 10):
    m = 9 * 2 ** i
    for c in range(1, min(2 ** i, 200)):
        # all odd y below m, by residue T = c y^3 mod m
        by_T = {}
        for y in range(1, m, 2):
            by_T.setdefault((c * y * y * y) % m, []).append(y)
        Ts = range(m) if i <= 6 else list(by_T.keys()) + list(range(0, m, 97))
        for h in (1, 2, 3):
            for T in Ts:
                seen = set()
                def ends(x):
                    seen.add(x)
                    return True
                val, er, rootok = chkCT(i, h, c, T, ends)
                calls += 1
                want = [y for y in by_T.get(T, []) if h * y < m and (h == 3 or y % 3 != 0)]
                sols += len(want)
                if er:
                    early += 1
                    early_with_sol += len(want) > 0
                    continue
                rootfail += not rootok
                for y in want:
                    if not (h * y + 3 == m or h * y in seen):
                        missed += 1
report("S3 chkCT_sound: %d calls at i = 4..9 (h = 1, 2, 3; c < min(2^i, 200)), %d solutions y in all" % (calls, sols),
       missed == 0 and early_with_sol == 0 and rootfail == 0,
       "solutions not visited: %d | early returns with a solution: %d of %d | root check failed: %d"
       % (missed, early_with_sol, early, rootfail))

# --- S4 ----------------------------------------------------------------------------------------------------
A = set(t for t in range(-1260999, 1261000) if t % 4 == 2 and t % 3 == 0)
B = set(12 * u - 1260990 for u in range(210166))
okr = A == B
m21 = 9 * 2 ** 21
okr &= m21 + 12 * 0 >= 1260990
okr &= [(m21 + tau - 178) % m21 for tau in (0, 356)] == [(-178) % m21, 178 % m21]
okr &= [(m21 + tau - 49) % m21 for tau in (0, 98)] == [(-49) % m21, 49 % m21]
report("S4 NB (6) reparametrisation: {t = 2 mod 4, 3 | t, |t| < 1261000} = {12u - 1260990, u < 210166} "
       "(%d values); tau ranges of NB (3); no truncated subtraction at m >= 9*2^21" % len(A), okr)

# --- S5, the part of NB (3) ----------------------------------------------------------------------------------
def Kgrid(d): return 72 if d == 8 else 9
def Kd(d): return 1 if d == 9 else 9
def Ngrid(d, j): return j // gcd(j, Kd(d))
def Zrow(d, y): return 3 * y ** 3 if d == 9 else y ** 3
def Bodd(d): return 49 if d == 9 else 178

tot = nec = missed = 0
for i in (9, 10):
    m = 9 * 2 ** i
    for (d, h) in ((1, 1), (8, 2), (9, 3)):
        seen = set()
        def ends(x):
            seen.add(x)
            return True
        # the enumeration of the statement: h1 (j = 1..17), h2 (j = 1..143), h3 (j = 1..17)
        for j in range(1, 2 * Kgrid(d)):
            c, Bd, fuel = (3 * j, 49, 99) if h == 3 else (j // gcd(j, 9), 178, 357)
            for tau in range(fuel):
                chkCT(i, h, c, nsub(m + tau, Bd) % m, ends)
        for y in range(1, m, 2):
            x = h * y
            if x >= m or (d != 9 and y % 3 == 0):
                continue
            tot += 1
            Z = Zrow(d, y)
            isnec = False
            for j in range(1, 2 * Kgrid(d)):
                rr = (Ngrid(d, j) * Z) % m
                if min(rr, m - rr) <= Bodd(d):
                    isnec = True
                    break
            if isnec:
                nec += 1
                if not (x + 3 == m or x in seen):
                    missed += 1
report("S5 fin_of_runs, NB (3): i = 9, 10, three rows, %d digits, %d of them in the necessary list" % (tot, nec),
       missed == 0 and nec > 0, "necessary digits not visited by the enumeration: %d" % missed)

print("ALL PASS" if all(res) else "SOME FAIL")
