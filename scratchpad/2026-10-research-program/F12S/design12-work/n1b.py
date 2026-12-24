#!/usr/bin/env python3
"""Round 12, Amendment 1 (audit D4 and note N2): two tables for the legs N1a and N1b, from the definitions of
`R12Defs` (`w72`, `S5q`, `Adm`, `Tab`) mirrored in tab5q.py's way.  Exact rationals for N1b; 50-digit decimals
for the slack of N1a.

N1a: slack(j) = w72 j - min(1, 2f(j/72) + 2/(9*2^58)), j = 1..143, 2f(z) = (2 - z + sin(pi z)/pi)/2.
     Printed: the least slack, and every j with slack below 1e-7 (the precision the leg needs).
N1b: for every d in {1, 8, 9} and q in 1..143: t0(d, q) = the least t >= 1 with S5q d q t < 44/100.
     S5q d q t is nonincreasing in t >= 1 (every term is w*C*min(1, (c/t)^2)), so t >= t0 fails (5) and
     t < t0 passes it.  Checked here: for t < t0, Adm d q t holds exactly for the pairs of Tab d with that q
     (so N1b = the monotonicity lemma, one rational evaluation S5q d q t0 < 44/100 per (d, q): 429 in all, and
     a decidable check of Adm over t < t0).  Output: n1b_first_fail.txt (d, q, t0, S5q d q t0 as a fraction).
Run: python3 -I n1b.py tab5.json n1b_first_fail.txt ../sketch/round12/R12Defs.lean
"""
import sys, json
from fractions import Fraction as F
from math import gcd
from decimal import Decimal as D, getcontext

getcontext().prec = 60
PI = D('3.14159265358979323846264338327950288419716939937510582097494')
M0 = 9 * 2 ** 58

W72N = [999998, 999983, 999941, 999860, 999726, 999526, 999248, 998879, 998406, 997818, 997101, 996245, 995237,
        994066, 992721, 991192, 989468, 987540, 985397, 983031, 980433, 977595, 974508, 971166, 967562, 963688,
        959540, 955113, 950400, 945399, 940105, 934515, 928627, 922439, 915948, 909155, 902060, 894661, 886961,
        878960, 870661, 862066, 853178, 844002, 834540, 824799, 814784, 804499, 793953, 783150, 772100, 760809,
        749286, 737540, 725580, 713414, 701055, 688510, 675792, 662911, 649879, 636707, 623406, 609990, 596470,
        582859, 569170, 555415, 541608, 527761, 513887, 500001, 486114, 472240, 458393, 444586, 430831, 417142,
        403531, 390011, 376595, 363294, 350122, 337090, 324209, 311491, 298946, 286587, 274421, 262461, 250715,
        239192, 227901, 216851, 206048, 195502, 185217, 175202, 165461, 155999, 146823, 137935, 129340, 121041,
        113040, 105340, 97941, 90846, 84053, 77562, 71374, 65486, 59896, 54602, 49601, 44888, 40461, 36313, 32439,
        28835, 25493, 22406, 19568, 16970, 14604, 12461, 10533, 8809, 7280, 5935, 4764, 3756, 2900, 2183, 1595,
        1122, 753, 475, 275, 141, 60, 18, 3]
assert len(W72N) == 143
import re
# the table of the frozen definition itself (third argument: the sketch's R12Defs.lean) must be this list
assert [int(x) for x in re.findall(r'(\d+) / 1000000', open(sys.argv[3]).read())] == W72N


def dsin(x):
    # Taylor series in 60-digit decimals; |x| <= 2 pi
    term, tot, n = x, x, 1
    while abs(term) > D(10) ** -58:
        term = -term * x * x / ((n + 1) * (n + 2))
        tot += term
        n += 2
    return tot


def w72(j):
    return F(W72N[j - 1], 10 ** 6) if 1 <= j <= 143 else F(1)


def Kgrid(d): return 72 if d == 8 else 9
def Kd(d): return 1 if d == 9 else 9
def egrid(d, j): return gcd(j, Kd(d))
def rgrid(d, j): return Kd(d) // egrid(d, j)
def Ngrid(d, j): return j // egrid(d, j)
def Cq(r): return F(1) if r == 1 else (F(578, 1000) if r == 3 else F(1, 3))


def S5q(d, q, t):
    tot = F(0)
    for j in range(1, 2 * Kgrid(d)):
        if Ngrid(d, j) % q == 0:
            tot += w72(j * (72 // Kgrid(d))) * Cq(rgrid(d, j)) * \
                min(F(1), F(718 * q * rgrid(d, j), 100 * Ngrid(d, j) * t) ** 2)
    return tot


def Adm(d, q, t):
    return (1 <= q <= 143 and 1 <= t <= 700 and gcd(q, t) == gcd(q, 1152) and (t // gcd(q, 128)) % 2 == 1
            and (d != 9 or t % 3 == 0) and (d == 9 or q % 3 == 0 or t % 3 != 0) and q % 4 != 2
            and (d != 8 or q % 2 == 0))


# --- N1a
slack = []
for j in range(1, 144):
    z = D(j) / 72
    val = min(D(1), (2 - z + dsin(PI * z) / PI) / 2 + D(2) / M0)
    slack.append((D(W72N[j - 1]) / 10 ** 6 - val, j))
assert all(s > 0 for s, _ in slack)
print('N1a: all 143 entries of w72 are upper bounds; least slack %.3e at j = %d' % min(slack))
small = sorted((s, j) for s, j in slack if s < D('1e-7'))
print('N1a: %d entries with slack below 1e-7:' % len(small), ', '.join('j=%d: %.2e' % (j, s) for s, j in small))
print('N1a: entries with slack below 1e-8:', ', '.join('j=%d: %.2e' % (j, s) for s, j in small if s < D('1e-8')))

# --- N1b
ref = json.load(open(sys.argv[1]))
out = open(sys.argv[2], 'w')
out.write('# d q t0 S5q(d,q,t0)   (t0 = least t >= 1 with S5q d q t < 44/100; S5q nonincreasing in t)\n')
ok, nsum, big, allv = True, 0, [], []
for d in (1, 8, 9):
    tab = {(q, t) for q, t in ref[str(d)]}
    for q in range(1, 144):
        t0 = 1
        while S5q(d, q, t0) >= F(44, 100):
            t0 += 1
            assert t0 <= 700
        v0 = S5q(d, q, t0)
        nsum += 1
        allv.append((v0, d, q, t0))
        if t0 > 1:
            assert S5q(d, q, t0 - 1) >= F(44, 100)
            big.append((d, q, t0))
        adm = {(q, t) for t in range(1, t0) if Adm(d, q, t)}
        ok &= adm == {p for p in tab if p[0] == q}
        # no pair of the list at or beyond t0
        ok &= all(t < t0 for (q1, t) in tab if q1 == q)
        out.write('%d %d %d %d/%d\n' % (d, q, t0, v0.numerator, v0.denominator))
out.close()
print('N1b: %d pairs (d, q); for t < t0 the admissible t are exactly the pairs of Tab d: %s' % (nsum, ok))
print('N1b: (d, q, t0) with t0 > 1:', ', '.join('(%d, %d, %d)' % x for x in big))
worst = max(allv, key=lambda r: r[0])
print('N1b: the tightest of the %d evaluations: d = %d, q = %d, t0 = %d: 44/100 - S5q = %.7f'
      % (nsum, worst[1], worst[2], worst[3], float(F(44, 100) - worst[0])))
