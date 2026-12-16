#!/usr/bin/env python3
"""XII-16 test T6: the case analysis of Theorem L (PROOF.md section 6) at the size of the theorem (m about 2*10^17
to 10^21), on synthetic class data.

For a modulus m (given by its factorisation), a class (g; Q; |tau|), a sign and an integer A with gcd(Q, A) = 1, the
relation is (q, tau, zeta) = (Q, +-g u, g A).  (The walls depend on the digit only through these numbers, so every
real class digit is covered by some (sign, A); synthetic A's that no real digit has make the test stricter.)

proof_D follows the proof step by step and returns the divisor D the proof uses to exclude a long end, or None if
the proof does not exclude (m, class).  Checks:
  (1) whenever proof_D returns D: wall_bound(m, Q, tau, gA, D) + 6 < m/10   [the proof's claim, with the proof's D];
  (2) proof_D is None exactly when table_allows(m, class) (the table of Theorem L as stated);
  (3) information: for the allowed (m, class): the least wall bound over many divisors, as a fraction of m.
usage: t6_table.py NREP SEED [T]   (T = the size of the moduli, default 2*10^17)"""
import sys, random, math
from collections import defaultdict
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

NREP, seed = int(sys.argv[1]), int(sys.argv[2])
TSIZE = int(sys.argv[3]) if len(sys.argv) > 3 else 2 * 10 ** 17
SHARP = len(sys.argv) > 4 and sys.argv[4] == 'sharp'   # Proposition L' (sharper constants in the heavy family)
random.seed(seed)
CLASSES = [(2, 1, 8), (2, 4, 4), (3, 1, 9), (4, 1, 8), (4, 1, 16), (4, 2, 16), (5, 1, 25), (6, 1, 36), (7, 1, 49),
           (8, 1, 64), (9, 1, 27), (9, 1, 54), (9, 2, 27), (9, 2, 54), (9, 3, 27)]


def Hstar(g, Q, at):
    return Fr(660 * (4 * at + 1) * Q, g) + 60


def vp(fac, p):
    return fac.get(p, 0)


def compatible(cls, fac):
    g, Q, at = cls
    e, f = vp(fac, 2), vp(fac, 3)
    if g == 2: return e == 1
    if g == 3: return f == 1
    if g == 4: return e == 2 if cls == (4, 1, 16) else e >= 2
    if g == 5: return vp(fac, 5) == 1
    if g == 6: return e == 1 and f == 1
    if g == 7: return vp(fac, 7) == 1
    if g == 8: return e == 3
    if g == 9: return f >= 2


def split(cls, fac):
    """S = part of m made of the primes of 2 tau, H = the rest (as factor dicts)."""
    g, Q, at = cls
    pi = set(factor(2 * at))
    S = {p: k for p, k in fac.items() if p in pi}
    H = {p: k for p, k in fac.items() if p not in pi}
    return S, H


def val(fd):
    n = 1
    for p, k in fd.items():
        n *= p ** k
    return n


def divs(fd, cap=None):
    ds = [1]
    for p, k in fd.items():
        ds = [d * p ** i for d in ds for i in range(k + 1) if cap is None or d * p ** i <= cap]
    return sorted(ds)


def proof_D(cls, fac, A):
    g, Q, at = cls
    u = at // g
    m = val(fac)
    e, f = vp(fac, 2), vp(fac, 3)
    S, H = split(cls, fac)
    Sv, Hv = val(S), val(H)
    p1 = min(H) if H else None
    # Step 4: half-integral walls with D = 1 (or 3)
    if cls == (7, 1, 49) and e == 0: return 1
    if cls == (8, 1, 64): return 1
    if cls == (6, 1, 36): return 3
    if g == 9 and Q % 2 == 1 and e == 0 and f == 2: return 1
    if cls == (2, 1, 8):
        return p1 if Hv != p1 else None      # D = h odd, both kinds of walls: m/(4h)
    # Step 1 (club): D = (S/g) h, S h >= 11, H/h > H*
    hs = Hstar(g, Q, at)
    for h in divs(H):
        if Sv * h >= 11 and Fr(Hv, h) > hs:
            return (Sv // g) * h
    if SHARP:
        # Proposition L': S h >= 110, N = g H/h >= N_min, H/h > 11 c1 + 0.6
        c1 = Fr(6 * (4 * at + 1) * Q, g)
        nmin = 2 * (4 * at + 2) ** 2
        for h in divs(H):
            if Sv * h >= 110 and g * Hv >= nmin * h and Fr(Hv, h) > 11 * c1 + Fr(3, 5):
                return (Sv // g) * h
    # Step 5: refinements in the heavy family
    if cls == (3, 1, 9) and e >= 2 and Hv > 1: return p1
    if cls == (5, 1, 25) and e >= 2 and Hv > 1: return p1
    if cls == (7, 1, 49) and e >= 2 and Hv > 1: return p1
    if cls in ((9, 1, 27), (9, 3, 27)):
        if f == 2 and Hv > 1: return p1
        if f >= 3 and 2 ** e * Hv >= 2689: return 3 ** (f - 2)
    if cls == (4, 1, 8) and e >= 4:
        if A % 2: return 1
        if Hv > 1: return p1
    if cls in ((9, 1, 54), (9, 2, 54)) and e >= 2 and 2 ** e * Hv >= 10561: return 3 ** (f - 2)
    return None


def table_allows(cls, fac):
    """the table of Theorem L / L+ : True if a long end of this class is NOT excluded at m."""
    g, Q, at = cls
    m = val(fac)
    e, f = vp(fac, 2), vp(fac, 3)
    primes = sorted(fac)
    big = [p for p in primes if p > 10 ** 6 + 3]

    def is_GP(G):          # m = G * P, P a (large) prime not dividing G
        return m % G == 0 and len(big) == 1 and fac[big[0]] == 1 and m // G == big[0]
    m6 = val({p: k for p, k in fac.items() if p > 3})
    modd = val({p: k for p, k in fac.items() if p > 2})
    W = val({p: k for p, k in fac.items() if p != 3})
    if cls == (2, 1, 8): return is_GP(2)
    if cls == (2, 4, 4): return is_GP(2) or is_GP(6) or is_GP(10)
    if cls == (3, 1, 9): return is_GP(3) or is_GP(6) or (e >= 2 and m == 3 * 2 ** e)
    if cls == (4, 1, 8): return is_GP(4) or is_GP(8) or (e >= 4 and m == 2 ** e)
    if cls == (4, 1, 16): return is_GP(4)
    if SHARP:
        if cls == (4, 2, 16): return is_GP(4) or is_GP(8) or (e >= 4 and modd <= 2177)
        if cls == (9, 1, 54):
            if e == 0: return f >= 3 and W <= 10560
            return W <= 10560 if e >= 2 else m6 <= 10560
        if cls == (9, 2, 27): return is_GP(9) or (m6 <= 2688 and not (e == 0 and f == 2))
        if cls == (9, 2, 54):
            if is_GP(9): return True
            if e == 0: return f >= 3 and W <= 10560
            return W <= 10560 if e >= 2 else m6 <= 10560
    if cls == (4, 2, 16): return is_GP(4) or is_GP(8) or (e >= 4 and modd <= 21510)
    if cls == (5, 1, 25): return is_GP(5) or is_GP(10) or (e >= 2 and m == 5 * 2 ** e)
    if cls == (6, 1, 36): return False
    if cls == (7, 1, 49): return e >= 2 and m == 7 * 2 ** e
    if cls == (8, 1, 64): return False
    if cls in ((9, 1, 27), (9, 3, 27)): return m == 9 * 2 ** e or (f >= 3 and W < 2689)
    if cls == (9, 1, 54):
        if e == 0: return f >= 3 and W <= 15973
        return W < 10561 if e >= 2 else m6 <= 15973      # e = 1 (m = 2 mod 4): Step 2(a) only, H <= H*
    if cls == (9, 2, 27): return is_GP(9) or (m6 <= 16046 and not (e == 0 and f == 2))
    if cls == (9, 2, 54):
        if is_GP(9): return True
        if e == 0: return f >= 3 and W <= 31886
        return W < 10561 if e >= 2 else m6 <= 31886      # e = 1: Step 2(a) only


def bigprime(lo, hi):
    while True:
        p = random.randrange(lo, hi) | 1
        if p % 5 and is_prime(p):
            return p


def mk(*parts):
    f = {}
    for n in parts:
        for p, k in (factor(n) if n < 10 ** 9 else {n: 1}).items():
            f[p] = f.get(p, 0) + k
    return f


def moduli():
    out = []
    T = TSIZE
    rt = math.isqrt(T)
    for G in list(range(1, 31)) + [36, 45, 48, 54, 63, 72, 81, 96, 108, 144, 162, 243]:
        P = bigprime(T // G + 1, 50 * T // G)
        out.append(('G*P', mk(G, P)))
        P1 = bigprime(max(1009, rt // (3 * G)), max(2018, rt))
        P2 = bigprime(max(P1, 3 * T // (G * P1)), 6 * max(P1, 3 * T // (G * P1)))
        out.append(('G*P1*P2', mk(G, P1, P2)))
        for p1 in (7, 11, 13, 101, 100003):
            out.append(('G*p1*P', mk(G, p1, bigprime(T // G + 1, 9 * T // G))))
        Pq = bigprime(math.isqrt(T // G) + 1, 2 * math.isqrt(T // G) + 1000)
        out.append(('G*P^2', mk(G, Pq, Pq)))
    # heavy-smooth shapes: 2^e 3^f H
    for Hh in [1, 7, 11, 13, 49, 77, 91, 121, 1001, 2143, 2153, 2161, 2179, 2687, 2689, 2693, 5503, 5507, 8191, 8209, 10559, 10567, 15971,
               15991, 16033, 16057, 18617, 18637, 21503, 21517, 24023, 24043, 31883, 31891, 65537, 1000003]:
        for (e, f) in [(0, 2), (0, 3), (0, 5), (2, 0), (2, 1), (2, 2), (2, 3), (3, 0), (3, 1), (3, 2), (4, 0),
                       (4, 1), (4, 2), (5, 3), (10, 1), (10, 2), (10, 6), (20, 0), (20, 1), (20, 2), (20, 4),
                       (30, 0), (0, 12), (2, 12), (3, 20), (40, 2), (12, 12)]:
            fa = mk(Hh) if Hh > 1 else {}
            # fill with powers of 2 or 3 up to the size of the theorem, keeping the pattern's "small" exponent
            for fill in (2, 3):
                fb = dict(fa)
                if e: fb[2] = fb.get(2, 0) + e
                if f: fb[3] = fb.get(3, 0) + f
                while val(fb) < T:
                    fb[fill] = fb.get(fill, 0) + 1
                out.append(('2^e 3^f H', fb))
    # extra factor 7 (class g = 7) and 5
    for e in (0, 2, 3, 10):
        for Hh in (1, 11, 13, 143, 18617, 18637, 1000003):
            fb = mk(7, Hh) if Hh > 1 else mk(7)
            if e: fb[2] = e
            fill = 2 if e >= 2 else None
            if fill:
                while val(fb) < T:
                    fb[2] += 1
            else:
                fb = mk(7, Hh, bigprime(T, 5 * T)) if Hh > 1 else mk(7, bigprime(T, 5 * T))
            out.append(('7-family', fb))
    return out


st = defaultdict(int)
bad = []
info = defaultdict(lambda: [1e9, None])
for rep in range(NREP):
    for shape, fac in moduli():
        m = val(fac)
        for cls in CLASSES:
            if not compatible(cls, fac):
                continue
            g, Q, at = cls
            allow = table_allows(cls, fac)
            for ia in range(6):
                sg = random.choice((1, -1))
                A = random.randrange(-10 ** 6, 10 ** 6)
                if math.gcd(Q, A) != 1:
                    continue
                t = sg * at
                z = g * A
                D = proof_D(cls, fac, A)
                st['cases'] += 1
                if (D is None) != allow:
                    # (4;1;8) with A odd at 2^e is excluded by the proof although the table lists 2^e (A even)
                    if not (cls == (4, 1, 8) and D is not None and allow):
                        bad.append(('table/proof mismatch', shape, m, cls, A, D, allow))
                if D is not None:
                    st['excluded by the proof'] += 1
                    wb = wall_bound(m, Q, t, z, D)
                    if wb is None or wb[0] + 6 >= Fr(m, 10):
                        bad.append(('bound fails', shape, m, cls, sg, A, D, wb and float(wb[0]) / m))
                    else:
                        st['bound verified'] += 1
                else:
                    st['allowed by the table'] += 1
                    if ia >= 2:
                        continue
                    # information: least bound over divisors D <= 10^7 and their complements
                    ds = divs(fac, cap=10 ** 7)
                    best = None
                    for D2 in ds:
                        for D3 in (D2, m // D2 // g if (m // D2) % g == 0 else None, m // D2):
                            if not D3 or D3 == m or m % D3:
                                continue
                            if m // D3 < 2 * (4 * at + 2) ** 2:
                                continue
                            wb = wall_bound(m, Q, t, z, D3)
                            if wb and (best is None or wb[0] < best):
                                best = wb[0]
                    key = (cls, shape if shape != 'G*P' else '%d*P' % val({p: k for p, k in fac.items() if p < 10 ** 6}))
                    r = float(best) / m if best is not None else float('inf')
                    if r < info[key][0]:
                        info[key] = [r, m]
print(dict(st))
print("FAILURES:", len(bad))
for x in bad[:40]:
    print("  ", x)
print("\nallowed (m, class): least wall bound / m over the divisors tried (inf = no wall at all); < 0.1 would mean")
print("the table is not tight for that A:")
for k in sorted(info, key=str):
    print("  ", k, "%.4f" % info[k][0], info[k][1])
