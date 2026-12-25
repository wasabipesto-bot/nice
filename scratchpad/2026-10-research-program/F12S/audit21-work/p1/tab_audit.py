"""Auditor's own reproduction of TD 5 "Exact bounds" (the necessary table) and of N1a's w24 entries.
(1) w24 (copied from R15Defs by parsing the file) against min(1, 2f(j/24) + 2/m1), f by a 60-digit Decimal sine.
(2) the table: for d in 1, 8, 3 every (q, t), 1 <= q <= 47, 1 <= t <= 200, with Adm41 (re-implemented from the
    definition), and the verdict .44 <= S7 both with w24 (exact Fractions) and with the true weights (Decimal);
    compared with Tab41 and with TD's table.
"""
import re
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
from math import gcd
getcontext().prec = 60

def pi_dec():
    getcontext().prec += 2
    three = D(3); lasts, t, s, n, na, d, da = 0, three, 3, 1, 0, 0, 24
    while s != lasts:
        lasts = s; n, na = n + na, na + 8; d, da = d + da, da + 32; t = (t * n) / d; s += t
    getcontext().prec -= 2
    return +s
PI = pi_dec()
def sin_dec(x):
    getcontext().prec += 2
    i, lasts, s, fact, num, sign = 1, 0, x, 1, x, 1
    while s != lasts:
        lasts = s; i += 2; fact *= i * (i - 1); num *= x * x; sign *= -1; s += num / fact * sign
    getcontext().prec -= 2
    return +s

src = open('../../sketch/round15/R15Defs.lean').read()
blk = src[src.index('def w24'):src.index('.getD (j - 1) 1')]
w24 = [Fr(int(a), int(b)) for a, b in re.findall(r'(\d+) / (\d+)', blk)]
assert len(w24) == 47
m1 = 3 * 2 ** 58
out = []
mins = []
for j in range(1, 48):
    z = D(j) / D(24)
    f2 = (D(2) - z + sin_dec(PI * z) / PI) / D(2)          # 2 f(z)
    true = min(D(1), f2 + D(2) / D(m1))
    ent = D(w24[j - 1].numerator) / D(w24[j - 1].denominator)
    mins.append((ent - true, j))
    assert ent > true, j
out.append('N1a: all 47 entries of w24 exceed min(1, 2f(j/24) + 2/m1); least excess %.3e at j = %d, largest %.3e at j = %d'
           % (float(min(mins)[0]), min(mins)[1], float(max(mins)[0]), max(mins)[1]))
truew = {}
for j in range(1, 48):
    z = D(j) / D(24)
    truew[j] = min(D(1), (D(2) - z + sin_dec(PI * z) / PI) / D(2) + D(2) / D(m1))

def Kg(d): return 24 if d == 8 else 3
def rg(d, j): return 1 if d == 3 else 3 // gcd(j, 3)
def Ng(d, j): return j if d == 3 else j // gcd(j, 3)
def Cq(r): return Fr(1) if r == 1 else (Fr(578, 1000) if r == 3 else Fr(1, 3))
def adm(d, q, t):
    return (1 <= q <= 47 and 1 <= t <= 200 and gcd(q, t) == gcd(q, 96) and (t // gcd(q, 32)) % 2 == 1 and
            (d != 3 or t % 3 == 0) and (d == 3 or q % 3 == 0 or t % 3 != 0) and q % 4 != 2 and (d != 8 or q % 2 == 0))
def S7(d, q, t, exact):
    K = Kg(d); s = Fr(0) if exact else D(0)
    for j in range(1, 2 * K):
        N = Ng(d, j)
        if N % q: continue
        r = rg(d, j)
        if exact:
            s += w24[j * (24 // K) - 1] * Cq(r) * min(Fr(1), Fr(759 * q * r, 100 * N * t) ** 2)
        else:
            c = D(Cq(r).numerator) / D(Cq(r).denominator)
            s += truew[j * (24 // K)] * c * min(D(1), (D(759 * q * r) / D(100 * N * t)) ** 2)
    return s
TD = {1: [(1, t) for t in (1, 5, 7, 11, 13, 17, 19, 23, 25, 29)],
      8: [(4, 4), (4, 20), (4, 28), (8, 8), (16, 16)], 3: [(1, 3), (1, 9), (3, 3)]}
TAB = {1: [(1, 1), (1, 5), (1, 7), (1, 11), (1, 13), (1, 17), (1, 19), (1, 23), (1, 25), (1, 29)],
       8: [(4, 4), (4, 20), (4, 28), (8, 8), (16, 16)], 3: [(1, 3), (1, 9), (3, 3)]}   # Tab41, copied by hand
for d in (1, 8, 3):
    pas, pas_true, inmin, outmax = [], [], None, None
    nadm = 0
    for q in range(1, 48):
        for t in range(1, 201):
            if not adm(d, q, t): continue
            nadm += 1
            s = S7(d, q, t, True); st = S7(d, q, t, False)
            if s >= Fr(44, 100): pas.append((q, t)); inmin = min(inmin or s, s)
            else: outmax = max(outmax or s, s)
            if st >= D('0.44'): pas_true.append((q, t))
    # monotonicity in t (needed for "stop at the first failing t")
    out.append('d=%d: admissible %d; pass with w24: %s; pass with true weights identical: %s; equal to Tab41: %s;'
               ' equal to TD: %s; least passing S7 %.4f, largest failing S7 %.4f'
               % (d, nadm, pas, pas == pas_true, pas == TAB[d], pas == TD[d], float(inmin), float(outmax)))
# monotonicity in t is proved in Lean (n1b_mono41, compiled); not re-tested here
print('\n'.join(out))
