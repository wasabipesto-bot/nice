#!/usr/bin/env python3
"""XII-9: lists of bases b = 9M + 1, M prime.
  python3 -I mkbases9.py low  NPARTS PREFIX            every prime M with 100000 < 9M+1 <= 1000000
  python3 -I mkbases9.py high NPARTS PREFIX            the kill test's sample above 10^6 (SKETCH.md section 1)
  python3 -I mkbases9.py range MLO MHI NPARTS PREFIX   every prime MLO <= M < MHI
Writes PREFIX.<i>.txt (one base per line, round robin) and prints the count."""
import sys

def primes_upto(n):
    s = bytearray([1]) * (n + 1); s[0:2] = b'\x00\x00'
    i = 2
    while i * i <= n:
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, n + 1, i)))
        i += 1
    return s

def main():
    mode = sys.argv[1]
    if mode == 'low':
        nparts, pre = int(sys.argv[2]), sys.argv[3]
        s = primes_upto(111200)
        Ms = [M for M in range(2, 111112) if s[M] and 100000 < 9 * M + 1 <= 1000000]
    elif mode == 'high':
        nparts, pre = int(sys.argv[2]), sys.argv[3]
        s = primes_upto(1760000)
        def nxt(a, k=1):
            out = []; M = a
            while len(out) < k:
                if s[M]: out.append(M)
                M += 1
            return out
        Ms = []
        lo, hi = 111112, 900000
        for i in range(150):
            Ms += nxt(lo + (hi - lo) * i // 149)
        for a in (1000000, 1200000, 1500000, 1750000):
            Ms += nxt(a, 2)
        Ms = sorted(set(Ms))
    else:
        mlo, mhi, nparts, pre = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
        s = primes_upto(mhi)
        Ms = [M for M in range(max(2, mlo), mhi) if s[M]]
    fs = [open('%s.%d.txt' % (pre, i), 'w') for i in range(nparts)]
    for i, M in enumerate(Ms): fs[i % nparts].write('%d\n' % (9 * M + 1))
    for f in fs: f.close()
    print('%s: %d bases b = 9M + 1, M from %d to %d (b = 1 mod 5: %d)' % (mode, len(Ms), Ms[0], Ms[-1], sum(1 for M in Ms if (9 * M + 1) % 5 == 1)))

main()
