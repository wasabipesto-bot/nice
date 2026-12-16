# reading B: Lemma U (1)-(4) and (6) on real bases, every quantity of the left sides from the definitions.
import random, sys
sys.path.insert(0, '.')
from fractions import Fraction as Fr
from math import gcd, floor
from table import classdata, C2

random.seed(5)
n = bad = 0
for _ in range(3000):
    h = random.choice([2, 3, 9])
    N = random.randrange(10 ** 6, 10 ** 12)
    m = h * N
    a = random.randrange(1, h); Z = random.choice([1, -1]); x = Z + a * N
    if gcd(x, m) != 1: continue
    eps = random.choice([1, -1])
    k = random.randrange(-3000, 3000)
    X = x ** 3; q2, s = divmod(x * x, m); R = pow(s, -1, m)
    psik, tau0, Jk, w1, w2, c, qh, ct, e, psp, Psi = classdata(h, a, Z, eps, N, k)
    n += 1
    # (1)
    ok = (s == 1 + c * N and q2 == qh and (R - (1 + ct * N)) % m == 0 and X == Z + e * N)
    F = X * C2(k) + Fr(X * k, m) + Fr(X, m * m)
    sig = Fr(Z * k * h + 3 * a - eps * h, h * m) + Fr(Z, m * m)
    ok = ok and (F - eps * Fr(x * x, m) == X * C2(k) - eps * q2 + Fr(Psi, h * h) + sig)   # (2)
    z = (F / m) % 1; zp = (z + eps * Fr(s, m)) % 1
    base = F - eps * Fr(x * x, m)
    lifts = []
    if psik != 0:
        tp = tau0 + sig; ok = ok and 0 < tp < 1
        lifts = [(tp, w1), (tp - 1, w2)]
    else:
        lifts = [(sig, w1)]
    for t, om in lifts:
        jp = base - t
        if jp.denominator != 1: ok = False; break
        delta = (t + eps * (1 + Fr(2 * a * Z, h))) / m + Fr(eps, m * m)
        ok = ok and ((Fr(R * int(jp), m) - (zp + om - delta)) % 1 == 0)
        if psik != 0 and t == lifts[0][0]: ok = ok and int(jp) % h == Jk % h
    # (6)
    w = 2 * h * h; lam = random.randrange(-50, 50)
    F2 = X * C2(k + w * lam) + Fr(X * (k + w * lam), m) + Fr(X, m * m)
    q = Z * (w * w * C2(lam) + lam * (w * k + C2(w) + 6 * a * h * Z + Fr(w, m)))
    ok = ok and ((F2 / m - F / m - q / m) % 1 == 0)
    if not ok:
        bad += 1
        if bad < 5: print('FAIL', h, N, a, Z, eps, k)
print('Lemma U on real bases: cases', n, 'failures', bad)
