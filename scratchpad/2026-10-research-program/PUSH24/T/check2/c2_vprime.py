#!/usr/bin/env python3
"""Lemma V' adversarial, exact (Fractions).  For beta = z/q + nu and H, every distinct value eps of ||h beta||
(h <= H) is tried as the tightest eps, with the LARGEST admissible eta = #good/H (largest eta = smallest
allowed q-range 8/eta AND smallest bound 4 eps/(eta H): the hardest instance for that (beta, H, eps)).
Admissible: eps <= eta/16, eta H >= 2, eta <= 1.  Conclusion tested: min_{q <= 8/eta} ||q beta|| <= 4 eps/(eta H).
Also the old Lemma 1.2 bound for comparison, and smaller eta (eta = 2/H, the bottom of the range).
Run: nice -n 19 timeout 300 python3 -I c2_vprime.py"""
import math, random
from fractions import Fraction as Fr

random.seed(1212)


def dist(x):
    f = x - (x.numerator // x.denominator)
    return min(f, 1 - f)


worst = Fr(0)
worst_case = None
n = 0
fails = []


def test(beta, H):
    global worst, worst_case, n
    ds = [dist(h * beta) for h in range(1, H + 1)]
    srt = sorted(set(ds))
    cnt = {}
    for v in ds:
        cnt[v] = cnt.get(v, 0) + 1
    good = 0
    qbest = {}
    for eps in srt:
        good += cnt[eps]
        for eta in {Fr(good, H), Fr(2, H)}:
            if eta > 1 or eta * H < 2 or eps > eta / 16 or eta * H > good:
                continue
            n += 1
            qmax = math.floor(8 / eta)
            if qmax not in qbest:
                qbest[qmax] = min(dist(q * beta) for q in range(1, qmax + 1))
            best = qbest[qmax]
            bound = 4 * eps / (eta * H)
            if best > bound:
                fails.append((beta, H, eps, eta, best, bound))
            elif bound > 0:
                r = best / bound
                if r > worst:
                    worst, worst_case = r, (beta, H, eps, eta, best, bound)


# 1. structured: beta = z/q + nu, nu tiny, H up to 400
for q in range(1, 25):
    for z in range(0, q):
        if math.gcd(z, q) != 1:
            continue
        for H in (8, 17, 40, 97, 200, 400):
            for nu in (Fr(0), Fr(1, 7 * q * H), Fr(1, q * H), Fr(3, 2 * q * H), Fr(1, 3 * q * H * H),
                       Fr(-1, 5 * q * H), Fr(1, 64 * q), Fr(1, 17 * q * q * H), Fr(2, q * H * 9)):
                test(Fr(z, q) + nu / q, H)
# 2. random rationals with large denominators
for t in range(600):
    beta = Fr(random.randint(0, 10 ** 6), random.randint(1, 10 ** 6))
    test(beta, random.choice((10, 33, 64, 150, 300)))
print("admissible (beta, H, eps, eta) instances:", n)
print("failures:", len(fails))
for f_ in fails[:10]:
    print("  FAIL", [str(x) for x in f_])
print("worst ratio min||q beta|| / (4 eps/(eta H)) = %.4f" % float(worst))
if worst_case:
    print("  at beta=%s H=%s eps=%s eta=%s best=%s bound=%s" % tuple(str(x) for x in worst_case))
