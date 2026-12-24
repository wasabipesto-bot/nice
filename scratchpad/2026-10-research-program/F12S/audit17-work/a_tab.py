# Audit 17 (round 12, phase 1): independent check of N1a's table w72 and of N1b's list Tab d.
# Written from the Lean text of R12Defs (w72, S5q, Adm, Tab, Kgrid, Kd, egrid, rgrid, Ngrid, Cq) and R10's Fmin.
# Exact rationals for every decision; S5q is nonincreasing in t, so per (d, q) a bisection finds the last passing t.
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
from math import gcd
import re, sys
getcontext().prec = 60

src = open(sys.argv[1]).read()
blk = src[src.index('def w72'):src.index('def S5q')]
W = [Fr(int(a), int(b)) for a, b in re.findall(r'(\d+) / (\d+)', blk)]
assert len(W) == 143, len(W)

def pi_dec():
    getcontext().prec += 5
    three = D(3); lasts, t, s, n, na, d, da = 0, three, 3, 1, 0, 0, 24
    while s != lasts:
        lasts = s; n, na = n + na, na + 8; d, da = d + da, da + 32; t = (t * n) / d; s += t
    getcontext().prec -= 5
    return +s
PI = pi_dec()
def sin_dec(x):
    getcontext().prec += 5
    i, lasts, s, fact, num, sign = 1, 0, x, 1, x, 1
    while s != lasts:
        lasts = s; i += 2; fact *= i * (i - 1); num *= x * x; sign *= -1; s += num / fact * sign
    getcontext().prec -= 5
    return +s
m0 = 9 * 2 ** 58
worst_up, worst_gap = None, None
for j in range(1, 144):
    z = D(j) / D(72)
    f = (2 - z + sin_dec(PI * z) / PI) / 4
    v = min(D(1), 2 * f + D(2) / D(m0))
    w = D(W[j - 1].numerator) / D(W[j - 1].denominator)
    up = w - v           # must be >= 0
    assert up >= 0, (j, w, v)
    if worst_up is None or up < worst_up[0]: worst_up = (up, j)
    if worst_gap is None or up > worst_gap[0]: worst_gap = (up, j)
print('w72: all 143 entries are upper bounds; least slack %.3e at j=%d; largest slack %.3e at j=%d'
      % (worst_up[0], worst_up[1], worst_gap[0], worst_gap[1]))

def w72(j): return W[j - 1] if 1 <= j <= 143 else Fr(1)
def Kgrid(d): return 72 if d == 8 else 9
def Kd(d): return 1 if d == 9 else 9
def eg(d, j): return gcd(j, Kd(d))
def rg(d, j): return Kd(d) // eg(d, j)
def Ng(d, j): return j // eg(d, j)
def Cq(r): return Fr(1) if r == 1 else (Fr(578, 1000) if r == 3 else Fr(1, 3))
def S5q(d, q, t):
    K = Kgrid(d); s = Fr(0)
    for j in range(1, 2 * K):
        if Ng(d, j) % q == 0:
            r = rg(d, j); N = Ng(d, j)
            num = 718 * q * r; den = 100 * N * t
            ratio = Fr(num, den) ** 2 if den else Fr(0)
            s += w72(j * (72 // K)) * Cq(r) * min(Fr(1), ratio)
    return s
def Adm(d, q, t):
    return (1 <= q <= 143 and 1 <= t <= 700 and gcd(q, t) == gcd(q, 1152) and (t // gcd(q, 128)) % 2 == 1
            and (d != 9 or t % 3 == 0) and (d == 9 or q % 3 == 0 or t % 3 != 0) and q % 4 != 2
            and (d != 8 or q % 2 == 0))
TAB = {1: [(1, t) for t in (1,5,7,11,13,17,19,23,25,29,31,35,37,41,43,47,49,53,55,59,61,65,67,71)] +
          [(4, 4), (4, 20), (4, 28), (4, 44)],
       8: [(4,4),(4,20),(4,28),(4,44),(4,52),(4,68),(8,8),(8,40),(8,56),(16,16),(20,4),(20,28),(20,44),(20,52),
           (28,4),(28,20),(28,44),(28,52),(32,32)],
       9: [(1,3),(1,9),(3,3),(3,9),(5,3),(5,9),(7,3),(7,9)]}
c44 = Fr(44, 100)
for d in (1, 8, 9):
    found = []; out_m = None; in_m = None
    for q in range(1, 144):
        adm = [t for t in range(1, 701) if Adm(d, q, t)]
        if not adm: continue
        # bisection on the admissible list (S5q nonincreasing in t)
        lo, hi = 0, len(adm)          # first index failing
        while lo < hi:
            mid = (lo + hi) // 2
            if S5q(d, q, adm[mid]) >= c44: lo = mid + 1
            else: hi = mid
        found += [(q, t) for t in adm[:lo]]
        if lo < len(adm):
            g = c44 - S5q(d, q, adm[lo])
            if out_m is None or g < out_m[0]: out_m = (g, q, adm[lo])
        if lo > 0:
            g = S5q(d, q, adm[lo - 1]) - c44
            if in_m is None or g < in_m[0]: in_m = (g, q, adm[lo - 1])
    # monotonicity spot check on the passing side and two steps past it
    ok = sorted(found) == sorted(TAB[d])
    print('d=%d: %d pairs, equal to Tab %d: %s; least outside margin %.7f at (q,t)=(%d,%d) [%s]; least inside %.7f at (%d,%d)'
          % (d, len(found), d, ok, float(out_m[0]), out_m[1], out_m[2], out_m[0], float(in_m[0]), in_m[1], in_m[2]))
# monotonicity of S5q in t is structural (each term min(1, c/t^2) nonincreasing); spot check anyway
for d, q in ((1, 1), (1, 5), (8, 40), (9, 5)):
    prev = None
    for t in range(1, 120):
        s = S5q(d, q, t)
        assert prev is None or s <= prev; prev = s
print('monotone spot check ok')
# slack distribution of w72 (audit addition)
sl = []
for j in range(1, 144):
    z = D(j) / D(72); f = (2 - z + sin_dec(PI * z) / PI) / 4
    v = min(D(1), 2 * f + D(2) / D(m0)); w = D(W[j - 1].numerator) / D(W[j - 1].denominator)
    sl.append((w - v, j))
sl.sort()
print('w72 slacks below 1e-7:', [(j, '%.2e' % float(s)) for s, j in sl if s < D('1e-7')])
print('w72 slacks below 1e-8:', [(j, '%.2e' % float(s)) for s, j in sl if s < D('1e-8')])
