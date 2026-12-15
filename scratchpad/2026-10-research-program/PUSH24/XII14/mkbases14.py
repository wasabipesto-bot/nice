#!/usr/bin/env python3
"""XII-14 kill test KT-0: bases b = d*P + 1, P prime.

  python3 -I mkbases14.py TAG  d1,d2,...  m1,m2,...   -> kt_TAG.meta.txt ("b d P" per line), kt_TAG.0.txt, kt_TAG.1.txt

For every d and every target m_i: P = the least prime >= m_i/d with P > 3*d... (P must not divide d; P > d is
enforced) and b = d*P + 1 <= 1.6e7 (the program's limit).  Bases are dealt alternately to the two list files,
smallest first."""
import sys

def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def main():
    tag = sys.argv[1]
    ds = [int(t) for t in sys.argv[2].split(',')]
    ms = [int(float(t)) for t in sys.argv[3].split(',')]
    rows = []
    for d in ds:
        seen = set()
        for mt in ms:
            P = max(mt // d, d + 1)
            while not is_prime(P) or P in seen: P += 1
            seen.add(P)
            b = d * P + 1
            if b > 16000000: continue
            rows.append((b, d, P))
    rows.sort()
    with open('kt_%s.meta.txt' % tag, 'w') as f:
        for r in rows: f.write('%d %d %d\n' % r)
    for i in (0, 1):
        with open('kt_%s.%d.txt' % (tag, i), 'w') as f:
            for r in rows[i::2]: f.write('%d\n' % r[0])
    print('%d bases, sum of m = %.3e' % (len(rows), sum(r[0] for r in rows)))

main()
