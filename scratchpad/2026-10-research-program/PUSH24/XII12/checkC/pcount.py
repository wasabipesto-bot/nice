# Reading C: own segmented sieve; count primes in each verifier block [lo, hi) and compare with blocks_v.txt.
# usage: python3 pcount.py blocks_v.txt
import sys
from math import isqrt
blocks = [tuple(int(v) for v in line.split()) for line in open(sys.argv[1])]
top = max(b[1] for b in blocks)
lim = isqrt(top) + 1
base = bytearray([1]) * (lim + 1); base[0:2] = b"\0\0"
for i in range(2, isqrt(lim) + 1):
    if base[i]: base[i * i::i] = bytearray(len(base[i * i::i]))
bp = [i for i in range(2, lim + 1) if base[i]]
def count(lo, hi):
    tot = 0; SEG = 1 << 24
    for s in range(lo, hi, SEG):
        e = min(hi, s + SEG); seg = bytearray([1]) * (e - s)
        for p in bp:
            if p * p >= e: break
            st = max(p * p, (s + p - 1) // p * p)
            seg[st - s::p] = bytearray(len(seg[st - s::p]))
        for v in range(s, min(e, 2)): seg[v - s] = 0
        tot += sum(seg)
    return tot
# coverage: blocks contiguous from 101 (or their first lo) to 654,400,000
bs = sorted(blocks); gaps = [(a[1], b[0]) for a, b in zip(bs, bs[1:]) if a[1] != b[0]]
print("first", bs[0][0], "last", bs[-1][1], "nblocks", len(bs), "gaps/overlaps", gaps)
bad = 0; total = 0
for lo, hi, primes, digits, ends_ok, fails in bs:
    c = count(max(lo, 5), hi)
    total += c
    if c != primes: bad += 1; print("MISMATCH", lo, hi, primes, c)
    print(lo, hi, primes, c, digits, ends_ok, fails, flush=True)
print("TOTAL primes", total, "blocks with mismatch", bad)
