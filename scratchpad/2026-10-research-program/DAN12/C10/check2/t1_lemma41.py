# Lemma 4.1 by brute force, exact rational arithmetic.
# Statement: beta real, H>=1 int, 0<eta<=1, 0<eps<=eta/16, H>=64/eta^2. If #{1<=h<=H : ||h beta|| <= eps} >= eta*H
# then some 1<=q<=8/eta has ||q beta|| <= 8 q eps/(eta H)  (<= 64 eps/(eta^2 H)).
# Falsifier: any instance meeting the hypotheses where no such q exists (reported as ratio > 1).
import random, sys
from fractions import Fraction as F
from math import gcd, floor, ceil

random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)

def nd(x):  # ||x|| for Fraction
    f = x - floor(x)
    return min(f, 1 - f)

def count_good(beta, H, eps):
    n, d = beta.numerator, beta.denominator
    thr = eps * d  # ||h beta|| <= eps  <=>  min(r, d-r) <= eps*d
    c = 0
    r = 0
    for h in range(1, H + 1):
        r += n
        r %= d
        if min(r, d - r) <= thr:
            c += 1
    return c

def best_ratio(beta, H, eta, eps):
    Q1 = floor(F(8) / eta)
    best = None
    for q in range(1, Q1 + 1):
        bound = F(8) * q * eps / (eta * H)
        v = nd(q * beta)
        rat = v / bound if bound > 0 else (0 if v == 0 else float('inf'))
        if best is None or rat < best[0]:
            best = (rat, q)
    return best

worst = (0, None)
n_hyp = 0
n_tests = 0
def test(beta, H, eta, eps, tag):
    global worst, n_hyp, n_tests
    assert 0 < eta <= 1 and 0 < eps <= eta / 16 and H >= 64 / eta ** 2
    n_tests += 1
    c = count_good(beta, H, eps)
    if c < eta * H:
        return None
    n_hyp += 1
    rat, q = best_ratio(beta, H, eta, eps)
    if rat > worst[0]:
        worst = (float(rat), (tag, str(beta)[:40], H, str(eta), str(eps), q, c))
    if rat > 1:
        print('COUNTEREXAMPLE', tag, beta, H, eta, eps, c, rat, q)
    return rat

def rand_eta():
    return F(random.choice([1, 1, 2, 3, 4, 5, 6, 8, 10]), random.choice([1, 2, 3, 4, 5, 6, 8, 10, 12]))

# (i) random betas
for it in range(300):
    eta = rand_eta()
    if eta > 1 or eta < F(1, 12):
        continue
    H = ceil(64 / eta ** 2) + random.choice([0, 0, 1, 7, 100])
    if H > 9300:
        continue
    eps = eta / 16 * F(random.choice([1, 1, 1, 2, 3, 5]), random.choice([1, 2, 5]))
    if eps > eta / 16:
        eps = eta / 16
    q0 = random.randint(1, 12)
    a = random.randint(0, q0 - 1)
    nu = F(random.randint(-10 ** 6, 10 ** 6), 10 ** 6) * F(random.choice([1, 10, 100]), H * 10)
    beta = F(a, q0) + nu
    test(beta, H, eta, eps, 'rand')

# (ii) adversarial: beta = a/q0 + nu with nu scanned upward to the edge of the hypothesis
for it in range(160):
    eta = random.choice([F(1), F(1, 2), F(1, 3), F(1, 4), F(1, 5), F(1, 6), F(2, 3), F(3, 4)])
    H = ceil(64 / eta ** 2) + random.choice([0, 1, 3])
    eps = eta / 16
    Q1 = floor(8 / eta)
    q0 = random.randint(1, min(Q1 + 3, 60))  # includes q0 slightly beyond 8/eta
    a = random.randint(0, q0 - 1)
    while gcd(a, q0) != 1:
        a = random.randint(0, q0 - 1)
    # scan nu = j * step
    step = F(1, 64) * 8 * eps / (eta * H)  # 1/64 of the conclusion's q=1 bound
    last_ok = None
    for j in range(0, 64 * 8 * 4):
        beta = F(a, q0) + j * step
        r = test(beta, H, eta, eps, 'edge q0=%d' % q0)
        if r is None and j > 0 and last_ok is not None and j > last_ok + 40:
            break
        if r is not None:
            last_ok = j

# (iii) near-irrational betas: convergents of sqrt2, golden ratio, pi-ish with eps max
import math
for name, x in [('sqrt2', F(14142135623730951, 10 ** 16)), ('phi', F(16180339887498949, 10 ** 16)),
                ('pi', F(31415926535897932, 10 ** 16)), ('e/7', F(27182818284590452, 7 * 10 ** 16))]:
    for eta in [F(1), F(1, 2), F(1, 4), F(1, 8)]:
        H = ceil(64 / eta ** 2)
        if H > 9300:
            continue
        test(x, H, eta, eta / 16, name)

print('tests', n_tests, 'with hypothesis met', n_hyp)
print('worst ratio min_q ||q beta|| / (8 q eps/(eta H)) =', worst)
