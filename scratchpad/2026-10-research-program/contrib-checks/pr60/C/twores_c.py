#!/usr/bin/env python3
"""Referee C, PR 60: exact test of the two-residue count (the improved XII5 Lemma 9, c_1 = 2) at small mixed m.

For m = 2^i 3^j, a unit x (s = x^2 mod m a unit), an offset l and a subset I of [0, T) of size n2 = ceil(T/2),
a_i = [l + i s]_m. For every divisor D of m, n = m/D, b = m + 1, a pair (i, i') "contributes" iff some integer v has
|Delta + v b/n| < 1/2, Delta = a_i - a_i' (exact: |n Delta + v b| < n/2). Claims tested:
 (C1) for each fixed i the contributing i' lie in at most 2 residue classes modulo D;
 (C2) #contributing pairs <= n2 * 2 * N_D, N_D = 1 + floor((T - 1)/D);
 (C3) (float, small D only) sum_{n | h, |h| < 2b} F(h/b) |P(h)|^2 <= (b/n) * 2 N_D / n2.
Also counts how often 2 classes are really needed (so the bound 2 is not vacuous) and how often the old
three-residue bound would be needed (never, if C1 holds).
"""
import random, math, cmath, sys

random.seed(60)


def F(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0


def divisors(m):
    out = []
    a = 1
    while m % a == 0:
        c = a
        while m % c == 0:
            out.append(c)
            c *= 3
        a *= 2
    return sorted(out)


def test(m, xs, stats):
    b = m + 1
    E = -(-888 * m // 10000)
    T = (E - 5) // 2
    n2 = -(-T // 2)
    divs = divisors(m)
    for x in xs:
        s = x * x % m
        assert math.gcd(s, m) == 1
        for trial in range(2):
            l = random.randrange(m)
            if trial == 0:
                I = list(range(n2))                       # a block
            else:
                I = sorted(random.sample(range(T), n2))   # a random subset
            a = [(l + i * s) % m for i in I]
            for D in divs:
                n = m // D
                ND = 1 + (T - 1) // D
                pairs = 0
                for ii, ai in enumerate(a):
                    cls = set()
                    for jj, aj in enumerate(a):
                        De = ai - aj
                        v = round(-n * De / b)
                        okc = any(abs(n * De + vv * b) * 2 < n for vv in (v - 1, v, v + 1))
                        if okc:
                            cls.add(I[jj] % D)
                            pairs += 1
                    stats['maxcls'] = max(stats['maxcls'], len(cls))
                    if len(cls) == 2:
                        stats['two'] += 1
                    if len(cls) > 2:
                        stats['bad1'] += 1
                stats['rows'] += 1
                if pairs > n2 * 2 * ND:
                    stats['bad2'] += 1
                if D <= 64:
                    tot = 0.0
                    kmax = int(2 * b / n) + 1
                    for k in range(-kmax, kmax + 1):
                        h = n * k
                        if abs(h) >= 2 * b:
                            continue
                        P = sum(cmath.exp(-2j * math.pi * h * ai / b) for ai in a) / n2
                        tot += F(h / b) * abs(P) ** 2
                    bound = (b / n) * 2 * ND / n2
                    stats['c3'] += 1
                    stats['c3max'] = max(stats['c3max'], tot / bound)
                    if tot > bound * (1 + 1e-9):
                        stats['bad3'] += 1


def main():
    ms = sorted(2**i * 3**j for i in range(3, 12) for j in range(3, 8) if 2**i * 3**j <= 6000)
    stats = dict(maxcls=0, two=0, bad1=0, bad2=0, bad3=0, rows=0, c3=0, c3max=0.0)
    for m in ms:
        units = [x for x in range(1, m) if math.gcd(x, m) == 1]
        xs = random.sample(units, min(2, len(units))) + [1, m - 1]
        test(m, xs, stats)
        print(m, dict(stats), flush=True)
    print("moduli", ms)
    print("FINAL", stats)


if __name__ == "__main__":
    main()
