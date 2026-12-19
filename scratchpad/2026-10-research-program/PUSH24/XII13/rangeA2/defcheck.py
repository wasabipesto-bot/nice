#!/usr/bin/env python3
"""Digits from the definitions, with big integers, independent of the closed forms used in ra2.c.

 - b-adic expansion of -R/Q with 0 < R < Q, gcd(Q, b) = 1: purely periodic; with b^n = 1 (mod Q) the block is
   D = R(b^n - 1)/Q, and the real expansion of R/Q repeats the same block, so digit i of -R/Q (b-adic) is
   floor(b * ((R * b^-(i+1)) mod Q) / Q).
 - x^2/m^2 = 1 + (-rho), rho = (m^2 - x^2)/m^2: digits of -rho plus 1 with the carry done explicitly.
 - digit d >= 1 after the point of R/Q (real): floor(b * ((R * b^(d-1)) mod Q) / Q).

Modes:
  defcheck.py cmp FILE_IN FILE_OUT   FILE_IN lines "M x kind pos" (as fed to ra2 dig), FILE_OUT its answers
  defcheck.py wit FILE              check every W line (and the window ranges) of ra2 run ... w
  defcheck.py gen N SEED LO HI       write N random queries (M prime in [LO, HI), random x, positions inside the window)
"""
import sys, random

def lowcube(M, x, j):
    m = 3 * M; b = m + 1; Q = m ** 3
    return b * ((x ** 3 * pow(b, -(j + 1), Q)) % Q) // Q

def lowsq(M, x, p):
    m = 3 * M; b = m + 1; Q = m * m; R = Q - x * x
    dig = lambda i: b * ((R * pow(b, -(i + 1), Q)) % Q) // Q
    carry = 1; i = 0
    while i < p and carry:
        if dig(i) == b - 1: i += 1          # digit becomes 0, carry continues
        else: carry = 0
    return (dig(p) + carry) % b

def highcube(M, x, d):
    m = 3 * M; b = m + 1; Q = m ** 3
    return b * ((x ** 3 * pow(b, d - 1, Q)) % Q) // Q

def highsq(M, x, j):
    m = 3 * M; b = m + 1; Q = m * m
    return b * ((x * x * pow(b, j - 1, Q)) % Q) // Q

def val(M, x, kind, pos):
    if kind == 'C':
        return lowcube(M, x, -pos - 1) if pos < 0 else highcube(M, x, pos + 1)
    return lowsq(M, x, pos) if kind == 'SL' else highsq(M, x, pos)

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def main():
    mode = sys.argv[1]
    if mode == 'gen':
        N, seed, lo, hi = map(int, sys.argv[2:6]); rnd = random.Random(seed)
        for _ in range(N):
            while True:
                M = rnd.randrange(lo, hi)
                if isprime(M): break
            m = 3 * M; E = (7 * m + 99) // 100
            x = rnd.randrange(1, m)
            if x % M == 0: continue
            kind = rnd.choice(['C', 'C', 'SL', 'SH'])
            if kind == 'C': pos = rnd.choice([rnd.randrange(-E, 0), rnd.randrange(2, E), rnd.randrange(-3 * m, 3 * m)])
            elif kind == 'SL': pos = rnd.choice([rnd.randrange(2, E), rnd.randrange(2, 3 * m)])
            else: pos = rnd.choice([rnd.randrange(1, E), rnd.randrange(1, 3 * m)])
            print(M, x, kind, pos)
    elif mode == 'cmp':
        q = [l.split() for l in open(sys.argv[2])]; a = [int(l) for l in open(sys.argv[3])]
        assert len(q) == len(a)
        bad = 0
        for (M, x, kind, pos), v in zip(q, a):
            if val(int(M), int(x), kind, int(pos)) != v: bad += 1; print('MISMATCH', M, x, kind, pos, v)
        print('cmp queries', len(q), 'mismatches', bad)
    elif mode == 'wit':
        n = bad = 0
        for l in open(sys.argv[2]):
            if not l.startswith('W'): continue
            _, M, x, end, c, s, D = l.split(); M, x, c, s, D = map(int, (M, x, c, s, D))
            m = 3 * M; E = (7 * m + 99) // 100; n += 1
            if end == 'L':
                ok = 0 <= c <= E - 1 and 2 <= s <= E - 1 and lowcube(M, x, c) == D == lowsq(M, x, s)
            else:
                ok = 3 <= c <= E - 4 and 2 <= s <= E - 3 and highcube(M, x, c) == D == highsq(M, x, s)
            if not ok: bad += 1; print('BAD', l.strip())
        print('witnesses', n, 'wrong', bad)

main()
