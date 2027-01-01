#!/usr/bin/env python3
# Referee A, pull request 322: own reproduction of the NUMBERS printed by the contributed check.py (question 6),
# with own code over the same parameter sets as the notes describe them. Standard library only, exact rationals.
import math
from fractions import Fraction as Q

LIMIT = 20_000_000
ops = 0
def tick(k=1):
    global ops
    ops += k
    if ops > LIMIT: raise SystemExit("size limit reached")

def is_clean(word, Z): return len(set(word)) == len(word) and set(word) <= Z
def nsub(a, c): return a - c if a >= c else 0
def digs(b, n, x):                      # first n fractional digits, floors
    out, y = [], x - math.floor(x)
    for _ in range(n):
        y *= b; d = math.floor(y); out.append(d); y -= d
    return out

def words(b, n):
    if n == 0:
        yield (); return
    for w in words(b, n - 1):
        for a in range(b): yield w + (a,)

cases = depleted = broken = 0
for b in range(2, 6):
    for mask in range(1 << b):
        Z = {k for k in range(b) if mask >> k & 1}
        for n in (0, 2, 4):
            for w in words(b, n):
                tick(b*b)
                cnt = sum(is_clean(w + (a1, a2), Z) for a1 in range(b) for a2 in range(b))
                assert cnt == nsub(len(Z), n) * nsub(nsub(len(Z), n), 1) * is_clean(w, Z)
                cases += 1
                depleted += (is_clean(w, Z) and len(Z) - n < 2)
                broken += (cnt != 0)
print("extension cases", cases, "clean words with < 2 letters left", depleted, "nonzero counts (b(b-1) differs)", broken)

samples = hits = lost = nonzero = 0
for b in (2, 3, 4, 6, 8, 10):
    for i in (1, 2, 3):
        for m in (1, 2, 3):
            if m > i: continue
            for N in (Q(32), Q(105, 2)):
                for xi in (Q(-5, 4), Q(0), Q(1, 2)):
                    js = range(math.ceil(N / 2 - xi), math.ceil(3 * N / 4 - xi))
                    ts = [(j + xi) / N for j in js]
                    for Z in (set(), set(range(b)), set(range(1, b)), set(range(0, b, 2))):
                        now = prev = 0
                        for t in ts:
                            sq, cu = digs(b, i, t * t), digs(b, i, t ** 3)
                            tick(4 * i)
                            hits += ((b**i * t * t).denominator == 1 or (b**i * t**3).denominator == 1)
                            w = sq + cu
                            w0 = sq[:-1] + cu[:-1]
                            now += is_clean(w, Z); prev += is_clean(w0, Z)
                            if cu[0] == 0:
                                lost += (is_clean(w, Z) != is_clean(sq + cu[1:], Z))
                        z = len(Z); n = 2 * (i - 1)
                        diff = Q(now, len(ts)) - Q(nsub(z, n) * nsub(nsub(z, n), 1), b * b) * Q(prev, len(ts))
                        nonzero += (diff != 0)
                        samples += 1
print("samples", samples, "boundary hits (counted once per forbidden set)", hits, "leading-zero failures", lost,
      "nonzero gaps", nonzero)
print("elementary steps", ops)
