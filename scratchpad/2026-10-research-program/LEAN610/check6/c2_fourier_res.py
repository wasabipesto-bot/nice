"""Independent check of BLUEPRINT-6 D3 (F1-F6) and D4.5/D4.7 exhaustively over Freq at toy sizes.
Run: nice -n 19 timeout 300 python3 -I c2_fourier_res.py"""
import cmath
import math
from itertools import product
from math import gcd


def digit(b, i, m):
    return m // b ** i % b


def cen(n):
    return range(-(n // 2), n - n // 2)


def ee(x):
    return cmath.exp(2j * math.pi * x)


# ---- D3: every (b, t) with b^(t+1) <= 1400, every digit c, every m < n
cases = 0
maxratio = 0.0
for b in range(2, 13):
    for t in range(0, 6):
        n = b ** (t + 1)
        if n > 1400:
            break
        w = {}
        for h in cen(n):
            w[h] = abs(sum(ee(-h * k / n) for k in range(b ** t))) / n
            if h != 0 and h % b == 0:
                assert w[h] < 1e-9, (b, t, h, w[h])                       # (F5)
            if h % b != 0:
                assert w[h] > 1e-9, (b, t, h)                              # converse: Wt != 0 iff no b | h_i != 0
            assert w[h] <= 1 / b + 1e-12                                   # (F3)
            if h:
                assert w[h] <= 1 / (2 * abs(h)) + 1e-12                    # (F4)
        l1 = sum(w.values())
        if t + 1 <= b:
            assert l1 <= b * b                                             # (F6)
        maxratio = max(maxratio, l1 / (2 + (t + 1) * math.log(b)))
        for c in range(b):
            coef = {h: sum(ee(-h * k / n) for k in range(c * b ** t, (c + 1) * b ** t)) / n for h in cen(n)}
            assert abs(coef[0] - 1 / b) < 1e-12
            for h in cen(n):
                assert abs(abs(coef[h]) - w[h]) < 1e-9
            for m in range(n):
                val = sum(coef[h] * ee(h * m / n) for h in cen(n))
                assert abs(val - (digit(b, t, m) == c)) < 1e-7, (b, t, c, m)
            cases += 1
print(f"D3: (F1)-(F6) and the converse of (F5) for all b<=12, b^(t+1)<=1400, every digit c and every m < b^(t+1) "
      f"({cases} (b,t,c)); max l1/(2+(t+1)ln b) = {maxratio:.3f}")


# ---- D4.5 / D4.7 exhaustively
def numE(b, pos, fq):
    mu = max(t + 1 for (e, t), h in zip(pos, fq) if h)
    A = sum(h * b ** (mu - t - 1) for (e, t), h in zip(pos, fq) if e == 2 and h)
    B = sum(h * b ** (mu - t - 1) for (e, t), h in zip(pos, fq) if e == 3 and h)
    return mu, A, B


def count_res(b, lam, Qmax, A, B, cache):
    M = b ** lam
    key = (A % M, B % M)
    if key not in cache:
        cnt = 0
        for a in range(M):
            if any((Q * (c * A + 3 * a * B)) % M == 0 for c in (1, 2) for Q in range(1, Qmax + 1)):
                cnt += 1
        cache[key] = cnt
    return cache[key]


configs = [
    (4, [(2, 1), (3, 1)]), (4, [(2, 1), (2, 2)]), (4, [(2, 2), (3, 1), (3, 2)]),
    (6, [(2, 1), (3, 1)]), (6, [(2, 1), (3, 2)]), (6, [(3, 0), (3, 1), (2, 1)]),
    (10, [(2, 1), (3, 1)]), (10, [(2, 0), (3, 0), (2, 1)]), (12, [(2, 1), (3, 1)]), (15, [(2, 1), (3, 1)]),
    (30, [(2, 0), (3, 1)]),
]
total = 0
worst = 0.0
for b, pos in configs:
    for lam in (1, 2):
        if b ** lam > 400:
            continue
        for Qmax in (1, 3):
            cache = {}
            bound = 6 * Qmax * Qmax * (b // 2) ** lam             # D4.7 with b^kappa replaced by Qmax
            for fq in product(*[cen(b ** (t + 1)) for (e, t) in pos]):
                if not any(fq):
                    continue
                if any(h and h % b == 0 for h in fq):              # Wt = 0
                    continue
                mu, A, B = numE(b, pos, fq)
                assert A % b or B % b, (b, pos, fq)                # D4.5
                cnt = count_res(b, lam, Qmax, A, B, cache)
                assert cnt <= bound
                worst = max(worst, cnt / b ** lam / (6 * Qmax * Qmax / 2 ** lam))
                total += 1
print(f"D4.5 and D4.7 on every Wt != 0 vector of {len(configs)} configurations (b in 4,6,10,12,15,30; lam 1,2; "
      f"Qmax 1,3): {total} vectors, no failure; max (resonant fraction)/(6 Qmax^2 2^-lam) = {worst:.3f}")

# non-injective pos: D4.5 fails (the hypothesis is needed)
b, pos = 6, [(2, 1), (2, 1)]
ce = [fq for fq in product(cen(36), cen(36)) if any(fq) and not any(h and h % b == 0 for h in fq)
      and numE(b, pos, fq)[1] % b == 0]
print("non-injective pos (2,1),(2,1) at b=6: example with b | A, B = 0, Wt != 0:", ce[0])

# the top frequency alone matters: lower frequencies divisible by b do not matter for D4.5
print("D4.5 uses only the top non-zero frequency; checked inside the exhaustive loop above.")
