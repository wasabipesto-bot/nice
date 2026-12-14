#!/usr/bin/env python3
"""XII-13: digit lists for probe3.c (lines "b n x1 ... xn", one per prime M of the range, stdout).

  python3 -I mkdig3.py MODE MLO MHI [M0list]
     MODE  t1all   every digit with 3 !| x of the classes (q0; tau) listed by Proposition A at M0list (default 3700000)
           t1small the classes (1; +-tau), |tau| <= 22, 3 !| x
           t3s2    the classes (2; +-1), (2; +-3), (2; +-5), (3; +-1), (3; +-2), (3; +-4) of 3 | x      (cut 7/100)
           t3s1    the classes (1; +-t), 2 <= t <= 6, of 3 | x (the digits of S outside K3)              (cut 13/100)
           k3      the class K3 = (1; +-1)
     for every prime MLO <= M < MHI.  Each digit is produced from the cube roots modulo M and re-checked against
     the definition of its class (including "lowest terms")."""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L

def primes_in(lo, hi):
    n = hi
    s = bytearray([1]) * (n + 1); s[0:2] = b'\x00\x00'
    i = 2
    while i * i <= n:
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, n + 1, i)))
        i += 1
    return [M for M in range(max(lo, 5), hi) if s[M]]

def classes(mode, M0list):
    if mode == 't1all':
        thr, t1 = L.table1(M0list, L.ALPHA)
        return [(1, q, t) for q, t, s in t1]
    if mode == 't1small':
        return [(1, 1, t) for t in range(1, L.TAU_SMALL + 1) if t % 3]
    if mode == 't3s2':
        return [(3, 2, 1), (3, 2, 3), (3, 2, 5), (3, 3, 1), (3, 3, 2), (3, 3, 4)]
    if mode == 't3s1':
        return [(3, 1, t) for t in range(2, L.TS + 1)]
    if mode == 'k3':
        return [(3, 1, 1)]
    raise SystemExit('mode?')

def digits(M, cls):
    out = set()
    for g, q, t in cls:
        for sg in (1, -1):
            ds = L.class3_digits(M, q, sg * t) if g == 3 else L.class1_digits(M, q, sg * t)
            out.update(ds)
    return sorted(out)

def main():
    mode, lo, hi = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    M0list = int(sys.argv[4]) if len(sys.argv) > 4 else 3700000
    cls = classes(mode, M0list)
    w = sys.stdout.write
    for M in primes_in(lo, hi):
        ds = digits(M, cls)
        w('%d %d %s\n' % (3 * M + 1, len(ds), ' '.join(map(str, ds))))

if __name__ == '__main__':
    main()
