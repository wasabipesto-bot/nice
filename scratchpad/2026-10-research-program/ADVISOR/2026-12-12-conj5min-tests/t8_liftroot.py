"""t8: advisor turn-2 Test B (lifted-column lemma on actual roots), composite p = b - 1.
n = R + C + H B^(m+1), R = (B-1)(1+B^m)/d, d = p (p odd) or 2p (p even), offsets multiples of P = d^3.
For column i, lift C_{i-1} -> C_{i-1} + p*l, l = 0..4p-1. At sample offsets y in every macro gap of column i in
each cube band, read the upper fractional part from a 8-digit window, identify it as x/U, and check:
(a) x is never 0 mod p where c_{i-1}(y) != c_i(y) (mod p), (b) over l the values x run through one coset
{r + p j} mod U, each exactly 4p/Q times, (c) r * (c_{i-1}-c_i)^(-1) mod p is the same for i and i+1 (when
invertible), (d) the square's digit at the same offsets (bands 0, m) never changes with l.
Usage: t8_liftroot.py b m Vmult x1mult x2mult"""
import sys
from fractions import Fraction as Fr
from math import gcd
b, m, Vm, x1m, x2m = (int(a) for a in sys.argv[1:6])
p = b - 1; d = p if p % 2 else 2 * p; P = d ** 3
V = Vm * P; x1, x2 = x1m * P, x2m * P
assert x1 < x2 < 2 * x1 and 3 * x2 < V
B = b ** V
assert pow(b, P, d ** 3) == 1
R = (B - 1) * (1 + B ** m) // d
assert (B - 1) * (1 + B ** m) % d == 0
Cs0 = [100 * p + 7 * i + 3 for i in range(m)]
D1 = [-100 * p + i * i + 1 for i in range(m)]
D2 = [-100 * p + 3 * i + 2 * i * i * i for i in range(m)]
def state(Cs, i, y):
    if i < 0 or i >= m: return 0
    s = Cs[i]
    for xj, Dj in ((x1, D1), (x2, D2)):
        if xj < y: s += Dj[i]
        elif i >= 1: s += Dj[i - 1]
    return s % p
macro = sorted({0, x1, x2, 2 * x1, x1 + x2, 2 * x2, 3 * x1, 2 * x1 + x2, x1 + 2 * x2, 3 * x2, V})
ys = [(lo + hi) // 2 for lo, hi in zip(macro, macro[1:]) if hi - lo > 2 * P // 3]
W = 8
def Uinfo(kk):
    f = Fr(3 * kk * p * p, d * d); a, s = f.numerator, f.denominator
    g = gcd(a, p); U = s * p * p // g
    return U, U // p
results = []
for i in (4, 5):
    obs3 = {}; obs2 = {}
    for l in range(4 * p):
        Cs = list(Cs0); Cs[i - 1] += p * l
        C = sum(Cs[k] * B ** k for k in range(m)) + b ** x1 * sum(D1[k] * B ** k for k in range(m)) \
            + b ** x2 * sum(D2[k] * B ** k for k in range(m))
        n = R + C + 1 * B ** (m + 1)   # H = 1: H_const = 1
        n2 = n * n; n3 = n2 * n
        for band in (0, m, 2 * m):
            col = (n3 // b ** ((band + i) * V)) % b ** V
            for y in ys:
                w = (col // b ** (y - W)) % b ** W     # digits y-W .. y-1 ; fraction of col / b^y
                obs3.setdefault((band, y), []).append(w)
        for band in (0, m):
            col = (n2 // b ** ((band + i) * V)) % b ** V
            for y in ys:
                obs2.setdefault((band, y), set()).add((col // b ** y) % b)
    for (band, y), ws in obs3.items():
        kk = 2 if band == m else 1
        U, Q = Uinfo(kk)
        xs = []
        ok_id = True
        for w in ws:
            x = round(w * U / b ** W)
            if abs(Fr(w, b ** W) - Fr(x, U)) > Fr(1, b ** W): ok_id = False
            xs.append(x % U)
        delta = (state(Cs0, i - 1, y) - state(Cs0, i, y)) % p
        if delta == 0:
            results.append((i, band, y, 'delta=0 skipped')); continue
        cnt = {}
        for x in xs: cnt[x] = cnt.get(x, 0) + 1
        r = xs[0] % p
        coset = all(x % p == r for x in xs) and len(cnt) == Q and set(cnt.values()) == {4 * p // Q}
        unit = (r * pow(delta, -1, p)) % p if gcd(delta, p) == 1 else None
        results.append((i, band, y, f"identified={ok_id} r={r} nonzero={r != 0} full-coset-uniform={coset} Q={Q} r/delta={unit}"))
    for (band, y), ds in obs2.items():
        results.append((i, 'sq' + str(band), y, f"square digits over lifts: {sorted(ds)}"))
for row in results: print(*row)
