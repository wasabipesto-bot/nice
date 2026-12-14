#!/usr/bin/env python3
"""XII-10: digit lists for probe.c.   python3 -I mkdig.py MODE M1 [M2 ...]   or   MODE range MLO MHI
One line "b n x1 ... xn" per prime M (b = 9M + 1).  MODE:
  r9old   the residual set R(m) of XII-9 (lists at M0 = 10^6; identical to PUSH24/XII9/mkrdig.py)
  res     the even classes listed at M0 = 1,777,778 (K9 excluded)
  c41     the class (4; +-1) of 3 | x only          (the bridge of PROOF section 9)
  c9      the five classes (2;+-3), (4;+-1), (4;+-3), (6;+-3), (8;+-1)
  c1      the even classes of 3 !| x listed at M0 = 1,777,778
"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib9 as L9

def primes_in(lo, hi):
    n = hi
    s = bytearray([1]) * (n + 1); s[0:2] = b'\x00\x00'
    i = 2
    while i * i <= n:
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, n + 1, i)))
        i += 1
    return [M for M in range(max(lo, 2), hi) if s[M]]

def classes(mode):
    if mode == 'r9old':
        _, t9 = L9.table9(10 ** 6); _, t1 = L9.table1(10 ** 6)
        c9 = [(q, t) for q, t, s in t9 if q % 2 == 0 and not (q == 2 and t == 1)]
        c1 = [(q, t) for q, t, s in t1 if q % 2 == 0]
    else:
        _, t9 = L9.table9(1777778); _, t1 = L9.table1(1777778)
        c9 = [(q, t) for q, t, s in t9 if q % 2 == 0 and not (q == 2 and t == 1)]
        c1 = [(q, t) for q, t, s in t1 if q % 2 == 0]
        if mode == 'c41': c9 = [(4, 1)]; c1 = []
        elif mode == 'c9': c1 = []
        elif mode == 'c1': c9 = []
    return c9, c1

def digits(M, c9, c1):
    res = []
    for q, t in c9:
        for sg in (1, -1): res.extend(L9.class9_digits(M, q, sg * t))
    for q, t in c1:
        for sg in (1, -1): res.extend(L9.class1_digits(M, q, sg * t))
    return sorted(set(res))

def main():
    mode = sys.argv[1]
    c9, c1 = classes(mode)
    if sys.argv[2] == 'range': Ms = primes_in(int(sys.argv[3]), int(sys.argv[4]))
    else: Ms = [int(a) for a in sys.argv[2:]]
    for M in Ms:
        ds = digits(M, c9, c1)
        sys.stdout.write('%d %d %s\n' % (9 * M + 1, len(ds), ' '.join(map(str, ds))))

if __name__ == '__main__': main()
