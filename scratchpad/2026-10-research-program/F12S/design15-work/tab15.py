"""Round 15 design, test T1: the rational table `w24` of the sketch and the lists `Tab41 d` recomputed from the
Lean definitions `Adm41`, `S7q` of `R15Defs` alone (exact rationals; this script mirrors those definitions line
by line), and the real inequality TD (7) by an independent 50-digit decimal evaluation.

Writes w24.txt (the table as Lean text), n1b15_first_fail.txt (per (d, q): the least t0 with S7q d q t0 < .44)
and checks: {(q, t) : Adm41 d q t and 44/100 <= S7q d q t} = the table of TD section 5.

Table entries: min(1, 2f(j/24) + 2/(3*2^58)) evaluated with 50 decimal digits (sine by its Taylor series, pi by
Machin's formula), rounded UP at 1e-6 after adding 1e-9; every entry is checked to exceed the 50-digit value.
"""
from fractions import Fraction as F
from math import gcd
from decimal import Decimal as D, getcontext, ROUND_CEILING
getcontext().prec = 60
M1 = 3 * 2 ** 58

def atan_inv(n):                 # arctan(1/n), 60 digits
    x = D(1) / n; s = D(0); k = 0; term = x
    while abs(term) > D(10) ** -58:
        s += term / (2 * k + 1) * (1 if k % 2 == 0 else -1); k += 1; term = term / (n * n)
    return s
PI = 4 * (4 * atan_inv(5) - atan_inv(239))
def dsin(x):
    s = D(0); term = x; k = 0
    while abs(term) > D(10) ** -58:
        s += term; k += 1; term = -term * x * x / ((2 * k) * (2 * k + 1))
    return s
def twof(z):                     # 2 f(z) for 0 <= z <= 2
    return (2 - z + dsin(PI * z) / PI) / 2

TRUE = [None] + [min(D(1), twof(D(j) / 24) + D(2) / M1) for j in range(1, 48)]
W24 = [None] + [F(int(((v + D(10) ** -9) * 10 ** 6).to_integral_value(rounding=ROUND_CEILING)), 10 ** 6) for v in TRUE[1:]]
for j in range(1, 48):
    wd = D(W24[j].numerator) / D(W24[j].denominator)
    assert TRUE[j] + D(10) ** -9 <= wd <= TRUE[j] + D('1.001e-6') + D(10) ** -9, j
    assert 0 < W24[j] <= 1
print('w24: 47 entries, each above the 50-digit value by 1e-9 to 1.002e-6; first', W24[1], 'last', W24[47])

def w24(j): return W24[j] if 1 <= j <= 47 else F(1)          # Lean: List.getD (j - 1) 1
def Kg14(d): return 24 if d == 8 else 3
def rg41(d, j): return 1 if d == 3 else 3 // gcd(j, 3)
def Ng14(d, j): return j if d == 3 else j // gcd(j, 3)
def Cq(r): return F(1) if r == 1 else (F(578, 1000) if r == 3 else F(1, 3))
def S7q(d, q, t):
    tot = F(0)
    for j in range(1, 2 * Kg14(d)):
        if Ng14(d, j) % q == 0:
            tot += w24(j * (24 // Kg14(d))) * Cq(rg41(d, j)) * min(F(1), F(759 * q * rg41(d, j), 100 * Ng14(d, j) * t) ** 2)
    return tot
def Adm41(d, q, t):
    return (1 <= q <= 47 and 1 <= t <= 200 and gcd(q, t) == gcd(q, 96) and (t // gcd(q, 32)) % 2 == 1
            and (d != 3 or t % 3 == 0) and (d == 3 or q % 3 == 0 or t % 3 != 0) and q % 4 != 2
            and (d != 8 or q % 2 == 0))
def S7real(d, q, t):             # TD (7) with the 50-digit weights (no rounding of the table)
    tot = D(0)
    for j in range(1, 2 * Kg14(d)):
        if Ng14(d, j) % q == 0:
            c = D(1) if rg41(d, j) == 1 else D('.578')
            tot += TRUE[j * (24 // Kg14(d))] * c * min(D(1), (D(759 * q * rg41(d, j)) / D(100 * Ng14(d, j) * t)) ** 2)
    return tot

TD = {1: [(1, t) for t in (1, 5, 7, 11, 13, 17, 19, 23, 25, 29)], 8: [(4, 4), (4, 20), (4, 28), (8, 8), (16, 16)],
      3: [(1, 3), (1, 9), (3, 3)]}
ok = True; ff = []
for d in (1, 8, 3):
    tab, inside, outside, realdiff = [], [], [], 0
    for q in range(1, 48):
        t0 = None
        for t in range(1, 202):
            v = S7q(d, q, t)
            if t0 is None and v < F(44, 100): t0 = t
            if not Adm41(d, q, t): continue
            r = S7real(d, q, t)
            if (v >= F(44, 100)) != (r >= D('.44')): realdiff += 1
            if v >= F(44, 100): tab.append((q, t)); inside.append((float(v - F(44, 100)), q, t))
            else: outside.append((float(F(44, 100) - v), q, t))
        assert t0 is not None
        # monotone: every t >= t0 fails
        assert all(S7q(d, q, t) < F(44, 100) for t in range(t0, 202))
        ff.append((d, q, t0))
    same = tab == TD[d]; ok &= same and realdiff == 0
    print('d', d, 'pairs', len(tab), 'equal to TD table:', same, 'rational/real verdicts differing:', realdiff,
          'least inside', min(inside), 'least outside', min(outside))
    print('   Tab41', d, ':', ', '.join('(%d, %d)' % p for p in tab))
print('ALL EQUAL' if ok else 'MISMATCH')
open('n1b15_first_fail.txt', 'w').write(''.join('%d %d %d\n' % x for x in ff))
print('first failing t0: max', max(x[2] for x in ff), 'number of (d,q) with t0 > 1:', sum(1 for x in ff if x[2] > 1))
rows = []
for a in range(0, 47, 8):
    rows.append('    ' + ', '.join('%d / 1000000' % (W24[j].numerator * (10 ** 6 // W24[j].denominator)) for j in range(a + 1, min(a + 9, 48))))
open('w24.txt', 'w').write(',\n'.join(rows) + '\n')
# the 3-row relation of w24 to round 12's w72 (information only): w24 j vs w72 (3 j)
