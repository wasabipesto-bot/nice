#!/usr/bin/env python3
"""Reference J, K by big integers straight from the definitions (small bases only).  Usage: ref_ends.py b x1 x2 ...
or ref_ends.py rand SEED N  (random small b = 3M+1, all digits) -> prints 'b x J K' lines."""
import sys, random

def low_digits(b, x, n):
    m = b - 1; B = b ** n
    sq = x * x * pow(m * m, -1, B) % B
    cu = (-x ** 3) * pow(m ** 3, -1, B) % B
    s = []; c = []
    for _ in range(n):
        s.append(sq % b); sq //= b; c.append(cu % b); cu //= b
    return s, c

def high_digits(b, x, n):
    m = b - 1; s = []; c = []
    r = x * x; Q = m * m
    for _ in range(n):
        r *= b; s.append(r // Q); r %= Q
    r = x ** 3; Q = m ** 3
    for _ in range(n):
        r *= b; c.append(r // Q); r %= Q
    return s, c  # s[i] = digit i+1 after the point

def J(b, x):
    m = b - 1; L = -(-b // 5)
    s, c = low_digits(b, x, L)
    seen = set()
    for v in range(1, L):
        for d in (s[v - 1], c[v - 1]):
            if d in seen: return v - 1
            seen.add(d)
    return L - 1

def K(b, x):
    m = b - 1; L = -(-b // 5)
    s, c = high_digits(b, x, L + 2)
    z2 = 0
    while s[z2] == 0: z2 += 1
    z3 = 0
    while c[z3] == 0: z3 += 1
    best = 7
    for u in range(7, L):
        forced = [s[i - 1] for i in range(z2 + 1, u - 2)] + [c[i - 1] for i in range(z3 + 1, u - 3)]
        if len(set(forced)) == len(forced): best = max(best, u)
        else: break
    return best

if __name__ == '__main__':
    if sys.argv[1] == 'rand':
        rng = random.Random(int(sys.argv[2]))
        for _ in range(int(sys.argv[3])):
            while True:
                M = rng.randrange(40, 160)
                if all(M % p for p in range(2, int(M ** .5) + 1)): break
            b = 3 * M + 1
            for x in range(1, b - 1):
                print(b, x, J(b, x), K(b, x))
    else:
        b = int(sys.argv[1])
        for x in map(int, sys.argv[2:]): print(b, x, J(b, x), K(b, x))
