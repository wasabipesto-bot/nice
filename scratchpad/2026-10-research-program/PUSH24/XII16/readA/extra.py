#!/usr/bin/env python3
"""Reading A: (1) table of Theorem L vs the long ends of elines (statement test, m <= 1e6);
(2) Proposition M with my B' at synthetic 3P, 4P, 8P, 9P; (3) targeted threshold moduli for Step 5 / Prop L'."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd
from fractions import Fraction as Fr
from lawb import bprime, divisors_f, factor, centred
from table import CLASSES, in_table_L, excluded, nextprime, is_prime, admissible, extra_2adic

def part1(path):
    tot = inn = 0; out = []; nocls = 0
    seen = set()
    for line in open(path):
        p = line.split()
        b, x = int(p[1]), int(p[2]); m = b - 1
        if m % 5 == 0 or m % 4 == 2: continue
        if (b, x) in seen: continue
        seen.add((b, x))
        g = gcd(x * x, m); X = x**3
        cls = None
        for Q in (1, 2, 3):
            for t in (centred(Q * X, g * m),):
                if t and (g, Q, abs(t)) in CLASSES and gcd(Q, (Q * X - t) // (g * m)) == 1:
                    cls = (g, Q, abs(t)); A = (Q * X - t) // (g * m); break
            if cls: break
        if cls is None: nocls += 1; continue
        tot += 1
        fac = factor(m)
        if in_table_L(cls, m, fac, A % 2 == 0, False): inn += 1
        else: out.append((m, x, cls))
    print('part1: long-end digits (5∤m, m≢2 mod 4)', len(seen), 'in a class', tot, 'in table', inn, 'outside', len(out), 'no class', nocls)
    print('  outside: max m', max((o[0] for o in out), default=None), out[:8])

def part2(rng, n):
    worst = {}
    for _ in range(n):
        G = rng.choice([3, 4, 8, 9])
        P = nextprime(2 * 10**17 // G + rng.randrange(10**15))
        m = G * P; fac = factor_small_G(G, P); divs = divisors_f(fac)
        claim = {3: Fr(m, 6) + 18, 8: Fr(m, 8) + 30, 9: Fr(m, 9) + 18}
        for cls in CLASSES:
            g, Q, t = cls
            if not admissible(g, fac) or not extra_2adic(cls, fac): continue
            for A in ((1,) if Q % 2 == 0 else (1, 2)):
                bs = bprime(m, divs, g, Q, t, A)
                if not bs: continue
                B = min(bs)[0] + 6
                if G == 4: c = Fr(m, 4) + 18 if cls == (4, 2, 16) else Fr(m, 8) + 18
                else: c = claim[G]
                ex = int(B) < -(-m // 10)
                key = (G, cls)
                worst[key] = max(worst.get(key, -10**30), float(B - c) if not ex else -1)
                if not ex and B > c: print('  PROP M VIOLATION', G, cls, A, float(B), float(c))
    for k in sorted(worst): print('  part2', k, 'max (bound - claim) over non-excluded:', worst[k])

def factor_small_G(G, P):
    f = factor(G); f[P] = f.get(P, 0) + 1; return f

def part3():
    # heavy moduli right at the thresholds of Step 5 / Prop L'
    bad = 0; n = 0
    lo = 2 * 10**17
    for H in [1, 5, 7, 11, 25, 35, 49, 77, 121, 2175, 2177, 2179, 2183, 2639, 2641, 2687, 2689, 2693, 10559, 10561, 10565, 15971, 15973, 15977, 16045, 16049, 21509, 21511, 21517, 31885, 31889]:
        if H % 3 == 0: continue
        for f in (0, 1, 2, 3, 5):
            for extra in (0, 2):
                e = 0
                while 2**e * 3**f * H < lo: e += 1
                e += extra
                for (ee, ff) in ((e, f), (2 if e >= 2 else e, None)):
                    if ff is None:
                        # small power of two, large power of three
                        ff = 0
                        while 2**ee * 3**ff * H < lo: ff += 1
                    m = 2**ee * 3**ff * H
                    if m % 4 == 2 or m % 5 == 0: continue
                    fac = factor(H)
                    if ee: fac[2] = ee
                    if ff: fac[3] = ff
                    divs = divisors_f(fac)
                    for cls in CLASSES:
                        g, Q, t = cls
                        if not admissible(g, fac) or not extra_2adic(cls, fac): continue
                        for A in ((1,) if Q % 2 == 0 else (1, 2)):
                            n += 1
                            ex, best = excluded(m, divs, cls, A)
                            for sharp in (False, True):
                                if not ex and not in_table_L(cls, m, fac, A % 2 == 0, sharp):
                                    bad += 1; print('  part3 PROBLEM', sharp, m, fac, cls, A, best)
    print('part3: heavy threshold cases', n, 'problems', bad)

if __name__ == '__main__':
    part3()
