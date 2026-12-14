#!/usr/bin/env python3
"""XII-9: for every prime M in [MLO, MHI) write one line  "b n x1 ... xn"  (b = 9M + 1) listing the digits of the
residual classes R(m) of Theorem 4 at M0 (default 10^6); with a fourth argument "odd" the digits of the listed
classes with odd q0 (closed by the walls, Theorem W) are appended.  The classes are recomputed from
lib9.table9 / table1 at M0.

  python3 -I mkrdig.py MLO MHI [M0 [odd]]   > lines        (stderr: counts)"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib9 as L

def primes_in(lo, hi):
    n = hi
    s = bytearray([1]) * (n + 1); s[0:2] = b'\x00\x00'
    i = 2
    while i * i <= n:
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, n + 1, i)))
        i += 1
    return [M for M in range(max(lo, 2), hi) if s[M]]

def main():
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    M0 = int(sys.argv[3]) if len(sys.argv) > 3 else 1000000
    with_odd = len(sys.argv) > 4 and sys.argv[4] == 'odd'
    _, t9 = L.table9(M0); _, t1 = L.table1(M0)
    c9 = [(q, t) for q, t, s in t9 if not (q == 2 and t == 1)]     # K9 itself is not tested
    c1 = [(q, t) for q, t, s in t1]
    nb = nd = 0
    for M in primes_in(lo, hi):
        if M < M0: continue
        res, odd = [], []
        for q, t in c9:
            for sg in (1, -1):
                (odd if q % 2 else res).extend(L.class9_digits(M, q, sg * t))
        for q, t in c1:
            for sg in (1, -1):
                (odd if q % 2 else res).extend(L.class1_digits(M, q, sg * t))
        res = sorted(set(res)); odd = sorted(set(odd) - set(res))
        ds = res + (odd if with_odd else [])
        sys.stdout.write('%d %d %s\n' % (9 * M + 1, len(ds), ' '.join(map(str, ds))))
        nb += 1; nd += len(ds)
    sys.stderr.write('primes %d, digits %d, classes: residual %d + %d, odd %d + %d\n' % (
        nb, nd, sum(1 for q, t in c9 if q % 2 == 0), sum(1 for q, t in c1 if q % 2 == 0),
        sum(1 for q, t in c9 if q % 2), sum(1 for q, t in c1 if q % 2)))

main()
