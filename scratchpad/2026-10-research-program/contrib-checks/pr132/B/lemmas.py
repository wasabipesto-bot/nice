# PR 132 referee B: exact tests of the lemmas, own code.
# U(k) = (m+1) X N(k) / m^3, N(k) = m^2 k(k-1)/2 + m k + 1, X = x^3 (my reading of Gap.U with Labels.phase)
import random, math, cmath, sys
from fractions import Fraction as F
random.seed(1320)

def N(m, k): return m * m * (k * (k - 1) // 2) + m * k + 1
def labU(m, X, k): return ((m + 1) * X * N(m, k)) // m ** 3 % (m + 1)   # floor(U) mod b
def fracU(m, X, k): return F(((m + 1) * X * N(m, k)) % m ** 3, m ** 3)
def fracdig(b, p, q, j): return b ** j * p // q % b
def lowdig_z(m, X, i):  # digit i of z = -X/m^3 b-adically
    b = m + 1; return (-X * pow(m ** 3, -1, b ** (i + 1))) % b ** (i + 1) // b ** i
def lead0(b, p, q): return 0 if q <= b * p else (1 if q <= b * b * p else 2)

def roots(m):
    M2 = 2 * m
    return [(x, 1 if pow(x, 3, M2) == 8 % M2 else -1) for x in range(1, m) if pow(x, 3, M2) in (8 % M2, (-8) % M2)]

# (a) label identity: floor(U(k)) mod b = high cube digit k+1 (k >= lead0) and low digit -k-1 (k <= -1)
bad = tot = 0
for _ in range(300):
    m = random.randrange(20, 5000); x = random.randrange(1, m); X = x ** 3; b = m + 1
    l0 = lead0(b, X, m ** 3)
    for k in list(range(l0, l0 + 25)) + list(range(-25, 0)):
        want = fracdig(b, X, m ** 3, k + 1) if k >= 0 else lowdig_z(m, X, -k - 1)
        tot += 1; bad += (labU(m, X, k) != want)
print('(a) label identity: %d cases, %d failures' % (tot, bad))

# (b) displacement: t | 2e(2k+g-1)+A  =>  U(k+g) - U(k) - e*8bg/m^2 in b*Z  (exact), and the converse fails
bad = tot = neg = 0
for _ in range(400):
    t = random.choice([7, 9, 11, 13, 15, 21, 25, 27, 33, 35, 49, 63, 99, 105])
    m = 2 * t * random.randrange(1, 4000)
    rs = [r for r in roots(m) if r[0] < m] if m < 60000 else []
    if not rs: continue
    x, e = random.choice(rs); X = x ** 3; A = (X - 8 * e) // (2 * m); assert X == 2 * m * A + 8 * e
    g = m // (2 * t); b = m + 1
    for k in random.sample(range(-3 * m, 3 * m), 30):
        D = F((m + 1) * X * (N(m, k + g) - N(m, k)), m ** 3) - e * F(8 * b * g, m * m)
        cond = (2 * e * (2 * k + g - 1) + A) % t == 0
        ok = D.denominator == 1 and D.numerator % b == 0
        if cond: tot += 1; bad += (not ok)
        elif ok: neg += 1
print('(b) displacement: %d congruent k tested, %d failures; non-congruent k where it still holds: %d' % (tot, bad, neg))

# (c) carry-arc: wherever labels at k and k+g differ (k congruent), frac U(k) lies in [1-d,1) (e=1) or [0,d) (e=-1);
#     and the converse: frac outside the arc => labels equal. Exact.
bad = tot = 0
for _ in range(300):
    t = random.choice([7, 9, 11, 13, 21, 27, 35])
    m = 2 * t * random.randrange(2, 3000)
    rs = roots(m)
    if not rs: continue
    x, e = random.choice(rs); X = x ** 3; A = (X - 8 * e) // (2 * m); g = m // (2 * t); b = m + 1
    d = F(8 * b * g, m * m)
    for k in random.sample(range(-2 * m, 2 * m), 40):
        if (2 * e * (2 * k + g - 1) + A) % t: continue
        differ = labU(m, X, k) != labU(m, X, k + g)
        fr = fracU(m, X, k)
        inarc = (1 - d <= fr < 1) if e == 1 else (0 <= fr < d)
        tot += 1; bad += (differ != inarc)
print('(c) labels differ <=> frac in arc: %d cases, %d failures' % (tot, bad))

# (d) two-harmonic lower bound: Re((2/3)e(v) - (1/2)e(2v)) >= 1/6 for |v| <= 7/24; min location; boundary value
def det(v): return (2 / 3) * math.cos(2 * math.pi * v) - 0.5 * math.cos(4 * math.pi * v)
grid = [i / 2400000 * (7 / 24) for i in range(-2400000, 2400001)]
mn = min(grid, key=det)
print('(d) min over grid of Re detect on |v|<=7/24: %.12f at v=%.6f; at v=+-7/24: %.6f; cos(7pi/12)=%.6f >= -1/3' %
      (det(mn), mn, det(7 / 24), math.cos(7 * math.pi / 12)))
yb = -(math.sqrt(6) - math.sqrt(2)) / 4
print('    exact boundary y=-(sqrt6-sqrt2)/4=%.9f, 1/6+(1-y)(y+1/3)=%.9f; where y=-1/3: |v|=%.6f > 7/24=%.6f' %
      (yb, 1 / 6 + (1 - yb) * (yb + 1 / 3), math.acos(-1 / 3) / (2 * math.pi), 7 / 24))
# (e) constants
for t in (7, 9, 11):
    m = 10 ** 6 * t * t
    print('(e) t=%d m=%d: delta=4(m+1)/(tm)=%s <= 7/12: %s; T=%d >= 9 sqrt m=%.1f: %s; r_min=m/gcd(m,16t^2)=%d; 1/sqrt r+sqrt m/T=%.5f < 1/8' %
          (t, m, float(F(4 * (m + 1), t * m)), F(4 * (m + 1), t * m) <= F(7, 12), m // (100 * t), 9 * math.sqrt(m),
           m // (100 * t) >= 9 * math.sqrt(m), m // math.gcd(m, 16 * t * t),
           1 / math.sqrt(m // math.gcd(m, 16 * t * t)) + math.sqrt(m) / (m // (100 * t))))
print('    smallest m with 4(m+1)/(7m) <= 7/12:', next(m for m in range(1, 1000) if 48 * (m + 1) <= 49 * m))
print('    7/48 < 1/6:', F(7, 48) < F(1, 6), ' 1/250+1/9 < 1/8:', F(1, 250) + F(1, 9) < F(1, 8))
