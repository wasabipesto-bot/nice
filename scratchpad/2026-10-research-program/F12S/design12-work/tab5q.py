"""Round 12 design, test T1b: the rational table `w72` of the sketch and the lists `Tab d` recomputed from the
Lean definitions `Adm`, `S5q` of `R12Defs` alone (exact rationals; this script mirrors those definitions line by
line). Writes w72.txt (the table as Lean text) and checks: {(q, t) : Adm d q t and 44/100 <= S5q d q t} = Tab d
(the lists of tab5.json, found by tab5.py from the real-valued inequality (5)).

Assumes: the table entries are upper bounds of min(1, 2f(j/72) + 2/(9*2^58)); here they are computed in double
precision and rounded UP at 1e-6 after adding 1e-9 (double error is below 1e-15), so every entry exceeds the true
value by at least 1e-9 and at most 1.001e-6.
"""
import sys, json
from fractions import Fraction as F
from math import gcd, sin, pi, ceil

M0 = 9 * 2 ** 58

def twof(z):
    return (2 - z + sin(pi * z) / pi) / 2

W72 = [None] + [F(ceil((min(1.0, twof(j / 72) + 2 / M0)) * 10 ** 6 + 1e-3), 10 ** 6) for j in range(1, 144)]
assert all(0 < w < 1 for w in W72[1:])

def w72(j):                      # Lean: List.getD (j - 1) 1
    return W72[j] if 1 <= j <= 143 else F(1)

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
            tot += w72(j * (72 // Kgrid(d))) * Cq(rgrid(d, j)) * min(F(1), F(718 * q * rgrid(d, j), 100 * Ngrid(d, j) * t) ** 2)
    return tot

def Adm(d, q, t):
    return (1 <= q <= 143 and 1 <= t <= 700 and gcd(q, t) == gcd(q, 1152) and (t // gcd(q, 128)) % 2 == 1
            and (d != 9 or t % 3 == 0) and (d == 9 or q % 3 == 0 or t % 3 != 0) and q % 4 != 2
            and (d != 8 or q % 2 == 0))

ref = json.load(open(sys.argv[1]))
ok = True
for d in (1, 8, 9):
    tab, inside, outside = [], [], []
    for q in range(1, 144):
        for t in range(1, 701):
            if not Adm(d, q, t):
                continue
            v = S5q(d, q, t)
            if v >= F(44, 100):
                tab.append([q, t]); inside.append((float(v - F(44, 100)), q, t))
            else:
                outside.append((float(F(44, 100) - v), q, t))
    same = tab == ref[str(d)]
    ok &= same
    print('d', d, 'pairs', len(tab), 'equal to tab5.json:', same, 'least inside', min(inside), 'least outside', min(outside))
print('ALL EQUAL' if ok else 'MISMATCH')
rows = []
for a in range(0, 143, 8):
    rows.append('    ' + ', '.join('%d / 1000000' % (W72[j].numerator * (10 ** 6 // W72[j].denominator)) for j in range(a + 1, min(a + 9, 144))))
open('w72.txt', 'w').write(',\n'.join(rows) + '\n')
for d in ('1', '8', '9'):
    print('Tab', d, ':', ', '.join('(%d, %d)' % (q, t) for q, t in ref[d]))
