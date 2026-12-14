#!/usr/bin/env python3
"""XII-13: aggregate the S/U lines of probe3 (stdin) for the bridge of Theorem R(c): python3 -I bridgeB_agg.py MLO MHI
Checks: one S line per prime of [MLO, MHI) (own sieve), in order, with C = ceil(7m/100); prints the U lines, the
totals and FNV-1a of the S lines; exit 1 if a prime is missing, a digit-end is undecided or PROBE-END is missing."""
import sys
def primes_in(lo, hi):
    s = bytearray([1]) * (hi + 1); s[0:2] = b'\x00\x00'
    i = 2
    while i * i <= hi:
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, hi + 1, i)))
        i += 1
    return [M for M in range(lo, hi) if s[M]]
lo, hi = int(sys.argv[1]), int(sys.argv[2])
ps = primes_in(lo, hi); idx = 0
nd = und = probes = nU = 0; hs = 1469598103934665603; ended = False; bad = 0; nd0 = 0
for line in sys.stdin:
    if line.startswith('S '):
        f = line.split(); b = int(f[1]); kv = dict(t.split('=') for t in f[2:])
        if idx >= len(ps) or b != 3 * ps[idx] + 1 or int(kv['C']) != -((-7 * (b - 1)) // 100): bad += 1
        idx += 1
        n = int(kv['n']); nd += n; und += int(kv['und']); probes += int(kv['probes'])
        if n == 0: nd0 += 1
        for ch in line.encode():
            hs ^= ch; hs = hs * 1099511628211 % 2 ** 64
    elif line.startswith('U '):
        nU += 1
        if nU <= 20: print('UNDECIDED', line.strip())
    elif line.startswith('PROBE-END'): ended = True
print('M in [%d, %d): primes %d, S lines %d (order/cut errors %d), digits %d, primes with no digit %d, digit-ends undecided %d (U lines %d), cube digits computed %d, FNV-1a of the S lines %016x, PROBE-END %s' % (
    lo, hi, len(ps), idx, bad, nd, nd0, und, nU, probes, hs, 'seen' if ended else 'MISSING'))
sys.exit(1 if (bad or idx != len(ps) or und or nU or not ended) else 0)
