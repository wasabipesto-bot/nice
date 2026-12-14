#!/usr/bin/env python3
"""XII-13: lists of bases b = 3M + 1, M prime.
  python3 -I mkbases3.py kt NPARTS PREFIX      the kill test's sample (SKETCH.md section 1): the first prime M >= each of
                                               160 equally spaced points of [333334, 5300000] (m from 10^6 to 1.59*10^7)
                                               and of 40 equally spaced points of [33334, 333333] (m from 10^5 to 10^6)
  python3 -I mkbases3.py range MLO MHI NPARTS PREFIX   every prime MLO <= M < MHI
Writes PREFIX.<i>.txt (one base per line, round robin, largest first) and prints the count."""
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
    if mode == 'kt':
        nparts, pre = int(sys.argv[2]), sys.argv[3]
        s = primes_upto(5301000)
        def nxt(a):
            M = a
            while not s[M]: M += 1
            return M
        Ms = []
        lo, hi = 333334, 5300000
        for i in range(160): Ms.append(nxt(lo + (hi - lo) * i // 159))
        lo, hi = 33334, 333333
        for i in range(40): Ms.append(nxt(lo + (hi - lo) * i // 39))
        Ms = sorted(set(Ms))
    else:
        mlo, mhi, nparts, pre = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
        s = primes_upto(mhi)
        Ms = [M for M in range(max(2, mlo), mhi) if s[M]]
    fs = [open('%s.%d.txt' % (pre, i), 'w') for i in range(nparts)]
    for i, M in enumerate(reversed(Ms)): fs[i % nparts].write('%d\n' % (3 * M + 1))
    for f in fs: f.close()
    print('%s: %d bases b = 3M + 1, M from %d to %d (b = 1 mod 5: %d; M = 1 mod 3: %d)' % (mode, len(Ms), Ms[0], Ms[-1],
          sum(1 for M in Ms if (3 * M + 1) % 5 == 1), sum(1 for M in Ms if M % 3 == 1)))

main()
