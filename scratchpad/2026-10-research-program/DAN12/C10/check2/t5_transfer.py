# Lemma 6.1 transfer at b = 32 (k=5: w2=13, w3=19, R={0,30}) with exact rational arithmetic.
# For frequency families, Z(h) is estimated on a uniform sample of A_b (per class r too). For each h with a large class sum,
# we find (empirically) Q <= Qmax minimising R(Q)=max(||Q g3|| M^3, ||Q g2|| M^2) for g3=(b-1)^3 a3, g2=(b-1)^2(a2+3 n1 a3),
# then check exactly the transfer steps of Lemma 6.1:
#   (T1) ||Q' a3|| == ||Q g3||, Q' = Q (b-1)^3
#   (T2) ||Q' a2|| <= (b-1)||Q g2|| + 3 n1 ||Q g3||
#   (T3) b^w3 ||a3 - r3|| <= 64 b^4 * ||Q g3|| M^3 ;  b^w2 ||a2 - r2|| <= 208 b^4 * max(||Q g2||M^2, ||Q g3||M^3)
# Falsifiers: any of T1-T3 failing; or a frequency with a large class sum (|class mean| >= 0.3, ~20 se) whose g3,g2 admit no
# Q <= Qmax with R(Q) <= 10^4 (no major-arc structure); or "alpha3 near rational, alpha2 random" giving large |Z|.
import random, cmath, math, sys
from fractions import Fraction as F
sys.path.insert(0, '.')
from t4_model import setup, sample

k = 5
b, lo, hi, w2, w3, R = setup(k)
B2, B3 = b ** w2, b ** w3
rng = random.Random(5)
N = 12000
ns = sample(b, lo, hi, R, N, rng)
cls = {r: [n for n in ns if n % (b - 1) == r] for r in R}
n1 = {r: next(n for n in range(lo, lo + b) if n % (b - 1) == r) for r in R}
Mr = {r: (hi - 1 - n1[r]) // (b - 1) + 1 for r in R}
pre = {r: [(n * n % B2, n ** 3 % B3) for n in cls[r]] for r in R}
print('b=%d w2=%d w3=%d R=%s n1=%s M_r=%s sample per class=%s' % (b, w2, w3, R, n1, Mr, {r: len(cls[r]) for r in R}))

def class_mean(h2, h3, r):
    s = 0j
    for x2, x3 in pre[r]:
        ph = (h2 * x2 % B2) / B2 + (h3 * x3 % B3) / B3
        s += cmath.exp(2j * math.pi * ph)
    return s / len(pre[r])

def ndF(x):
    f = x - (x.numerator // x.denominator)
    return min(f, 1 - f)

def best_Q(g3, g2, M, Qmax=3000):
    best = None
    for Q in range(1, Qmax + 1):
        v = max(ndF(Q * g3) * M ** 3, ndF(Q * g2) * M ** 2)
        if best is None or v < best[0]:
            best = (v, Q)
    return best

def h_of(x, Bw):  # nearest h to x*b^w
    return round(x * Bw) % Bw

fails = []
rows = []
def examine(h2, h3, tag):
    a2, a3 = F(h2, B2), F(h3, B3)
    means = {r: class_mean(h2, h3, r) for r in R}
    Z = sum(means[r] * Mr[r] for r in R) / sum(Mr.values())
    r = max(R, key=lambda r: abs(means[r]))
    cm = abs(means[r])
    M = Mr[r]
    g3 = (b - 1) ** 3 * a3
    g2 = (b - 1) ** 2 * (a2 + 3 * n1[r] * a3)
    Rv, Q = best_Q(g3, g2, M)
    Qp = Q * (b - 1) ** 3
    t1 = ndF(Qp * a3) == ndF(Q * g3)
    t2 = ndF(Qp * a2) <= (b - 1) * ndF(Q * g2) + 3 * n1[r] * ndF(Q * g3)
    r3 = F(round(Qp * a3), Qp); r2 = F(round(Qp * a2), Qp)
    V3 = ndF(a3 - r3) * B3; V2 = ndF(a2 - r2) * B2
    t3 = V3 <= 64 * b ** 4 * ndF(Q * g3) * M ** 3 and V2 <= 208 * b ** 4 * max(ndF(Q * g2) * M ** 2, ndF(Q * g3) * M ** 3)
    if not (t1 and t2 and t3):
        fails.append((tag, h2, h3))
    rows.append((tag, round(abs(Z), 4), r, round(cm, 4), float(Rv), Q, float(V2), float(V3)))

for it in range(24):  # planted: alpha3 dyadic (exact), alpha2 near a'/q' (rounded), small integer offsets
    e = rng.choice([0, 1, 2, 3, 4, 5]); a = rng.randrange(2 ** e)
    qq = rng.choice([1, 2, 3, 4, 5, 6, 8, 9]); aa = rng.randrange(qq)
    examine(h_of(F(aa, qq), B2) + rng.choice([0, 0, 1, -1, 2]), (a * B3 // 2 ** e + rng.choice([0, 0, 1, -1])) % B3,
            'planted a3=%d/2^%d a2~%d/%d' % (a, e, aa, qq))
for it in range(8):  # alpha3 near a/q with q odd (rounded: phase error up to ~1/2 cycle) -> expect small
    q = rng.choice([3, 5, 7]); a = rng.randrange(1, q)
    examine(h_of(F(rng.randrange(4), 4), B2), h_of(F(a, q), B3), 'a3~%d/%d odd' % (a, q))
for it in range(10):  # alpha3 dyadic, alpha2 random -> expect small
    e = rng.choice([0, 1, 2, 3]); a = rng.randrange(2 ** e)
    examine(rng.randrange(B2), a * B3 // 2 ** e, 'a3 dyadic, a2 random')
for it in range(10):  # random
    examine(rng.randrange(B2), rng.randrange(B3), 'random')
for it in range(10):  # alpha2 offsets from 0: decay check
    off = rng.choice([1, 2, 4, 8, 16, 64, 1024])
    examine(rng.choice([-1, 1]) * off % B2, 0, 'a2 offset %d' % off)
for it in range(10):  # alpha3 offsets from 0
    off = rng.choice([1, 2, 4, 8, 64])
    examine(0, rng.choice([-1, 1]) * off % B3, 'a3 offset %d' % off)

for row in rows:
    print(row)
print('se of a class mean ~ %.4f' % (1 / math.sqrt(N / 2)))
big = [r for r in rows if r[3] >= 0.3]
print('frequencies with class |mean| >= 0.3:', len(big), ' max R(Q) among them:', max((r[4] for r in big), default=None),
      ' max Q among them:', max((r[5] for r in big), default=None))
print('a3-dyadic/a2-random max |Z|:', max(r[1] for r in rows if r[0].startswith('a3 dyadic')))
print('T1-T3 failures:', fails)
