"""Referee: Lemma 8 of W2/P1-CONJECTURE-T.md checked directly, i = 2 and i = 3: for every even node p at depth i
(representative P in [0, b^i)), C = P^2 // b^i, C' = P^3 // b^i, and EVERY t in [0, b): r = P + t b^i,
s = digit i of r^2, k = digit i of r^3; Pi2(r) = parity of digit i+1 of r^2 must equal [s != C mod 4], Pi3 likewise.
usage: python3 -I lemma8.py b [b ...]"""
import sys
for b in map(int, sys.argv[1:]):
    for i in (2, 3):
        bi = b ** i
        n = bad = 0
        for P in range(0, bi, 2):
            M = bi
            s2, s3 = P * P % M, P ** 3 % M
            L = []
            for _ in range(i):
                L += [s2 % b, s3 % b]; s2 //= b; s3 //= b
            if len(set(L)) != 2 * i:
                continue
            C, Cp = P * P // bi, P ** 3 // bi
            for t in range(b):
                r = P + t * bi
                s = r * r // bi % b; k = r ** 3 // bi % b
                pi2 = r * r // (bi * b) % b % 2; pi3 = r ** 3 // (bi * b) % b % 2
                n += 1
                if pi2 != int(s % 4 != C % 4) or pi3 != int(k % 4 != Cp % 4):
                    bad += 1
        print(f"b={b} i={i}: (node, t) pairs checked={n} violations={bad}")
