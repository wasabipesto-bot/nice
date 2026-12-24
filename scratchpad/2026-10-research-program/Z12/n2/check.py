#!/usr/bin/env python3
"""Small exhaustive checks of Lemmas 2.3, 2.6, 2.7, 2.9 of Z12/N2-ODD-PRIME-POWERS.md (no input files).

Usage: python3 -I check.py > check.out      (a few seconds; exact integer arithmetic except the alphabet sum)
"""
import cmath
import itertools
import math
import random
import sys


def vp(n, p):
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def lemma_2_3():
    bad = 0
    n = 0
    for b in range(5, 20001, 4):
        m = b - 1
        r = m // 2 - 1
        n += 1
        if (r * r + r ** 3 - b * (b - 1) // 2) % m != 0:
            bad += 1
    print(f"Lemma 2.3: b = 5, 9, ..., 19997 (b = 1 mod 4): {n} bases, failures {bad}")
    # b = 3 mod 4: no class at all (checked exhaustively for b <= 400)
    none = 0
    for b in range(7, 401, 4):
        m = b - 1
        t = (b * (b - 1) // 2) % m
        if any((x * x + x ** 3) % m == t for x in range(m)):
            none += 1
    print(f"            b = 3 mod 4, b <= 399: bases with a solvable class {none} (expected 0)")


def lemma_2_6():
    worst = 0.0
    c = math.cos(math.pi / 20)
    for b in list(range(2, 60)) + [61, 97, 125, 243, 343, 1001]:
        lo = 0.1 / b
        steps = 4000
        for i in range(steps + 1):
            x = lo + (0.5 - lo) * i / steps
            z = cmath.exp(2j * math.pi * x)
            s = abs((z ** b - 1) / (z - 1))
            worst = max(worst, s / (c * b))
    print(f"Lemma 2.6: max |S|/(cos(pi/20) b) on a grid of x in [1/(10b), 1/2], 64 bases: {worst:.6f} (<= 1 expected)")


def low_word(b, k, n):
    sq, cu = n * n, n ** 3
    w = []
    for _ in range(k):
        w.append(sq % b)
        w.append(cu % b)
        sq //= b
        cu //= b
    return w


def lemma_2_7():
    rng = random.Random(20261224)
    cases = [(3, 1, 6), (3, 2, 4), (3, 3, 2), (3, 4, 2), (5, 1, 5), (5, 2, 2), (5, 3, 1), (7, 1, 4), (7, 2, 2),
             (11, 1, 3), (13, 1, 3), (17, 1, 3), (29, 1, 2), (37, 1, 2), (3, 5, 1), (3, 6, 1)]
    worst = 0.0
    tot = 0
    for p, a, kmax in cases:
        b = p ** a
        j = -(-a // 3)
        q = p ** j
        Fs = [set(), {0}, {1}, {0, 1}, set(range(min(b, 3)))]
        for _ in range(3):
            Fs.append(set(rng.sample(range(b), min(b, max(1, b // 4)))))
        for k in range(1, kmax + 1):
            words = [low_word(b, k, n) for n in range(b ** k)]
            for F in Fs:
                m = len(F)
                fail = 0
                for w in words:
                    if len(set(w)) < 2 * k or any(d in F for d in w):
                        fail += 1
                C = 4 * k * k - 3 * k + 2 + (4 * k + 1) * m
                lhs, rhs = q * fail, b ** k * C
                tot += 1
                worst = max(worst, lhs / rhs)
                if lhs > rhs:
                    print(f"  VIOLATION p={p} a={a} k={k} |F|={m}: q*fail={lhs} > b^k*C={rhs}")
    print(f"Lemma 2.7: {tot} cases (b = p^a, depth k, forbidden set F), max q*failures/(b^k*C(k,m)) = {worst:.4f} (<= 1 expected)")
    # the three first-digit counts
    w2 = w3 = 0.0
    coll = 0
    for p, a in [(3, 1), (3, 2), (3, 3), (3, 4), (3, 5), (3, 6), (5, 1), (5, 2), (5, 3), (5, 4), (7, 1), (7, 2), (7, 3),
                 (11, 1), (11, 2), (13, 2), (17, 2), (101, 1)]:
        b = p ** a
        j = -(-a // 3)
        q = p ** j
        reg = [x for x in range(b) if x % q and (x - 1) % q and (3 * x - 2) % q]
        assert b - len(reg) <= 3 * b // q
        c2, c3 = {}, {}
        for x in reg:
            s, t = x * x % b, x ** 3 % b
            c2[s] = c2.get(s, 0) + 1
            c3[t] = c3.get(t, 0) + 1
            if s == t:
                coll += 1
        w2 = max(w2, max(c2.values()) / (2 * p ** (j - 1)))
        w3 = max(w3, max(c3.values()) / (3 * p ** (2 * j - 2)))
    print(f"            first digit, 18 bases: regular collisions x^2 = x^3: {coll} (0 expected); "
          f"max square-fibre/(2p^(j-1)) = {w2:.3f}, max cube-fibre/(3p^(2j-2)) = {w3:.3f} (<= 1 expected)")


def lemma_2_9():
    worst0 = 0.0
    npairs = 0
    viol = 0
    attained = []
    for p, tmax in [(3, 4), (5, 3), (7, 2), (11, 2), (13, 1), (17, 1), (19, 1)]:
        for t in range(1, tmax + 1):
            q = p ** t
            bound = 2 * p ** (t // 2) if p >= 5 else 6 * 3 ** ((t - 1) // 2)
            best = 0
            for u in range(q):
                for v in range(q):
                    if u % p == 0 and v % p == 0:
                        continue
                    npairs += 1
                    n0 = 0
                    for x in range(q):
                        if (x * (2 * u + 3 * v * x)) % q == 0:
                            n0 += 1
                    if n0 > bound:
                        viol += 1
                    best = max(best, n0)
            worst0 = max(worst0, best / math.sqrt(12 * q))
            attained.append(f"{q}:{best}/{bound}")
    print(f"Lemma 2.9: {npairs} primitive pairs (u, v) mod p^t; violations of the stated bound: {viol}; "
          f"max N/sqrt(12 p^t) = {worst0:.4f} (<= 1 expected)")
    print("            modulus:largest N found/stated bound  " + " ".join(attained))


if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    if which in ("all", "23"):
        lemma_2_3()
    if which in ("all", "26"):
        lemma_2_6()
    if which in ("all", "27"):
        lemma_2_7()
    if which in ("all", "29"):
        lemma_2_9()
