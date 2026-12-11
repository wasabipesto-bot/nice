"""Toy experiments in composite bases (referee check of C10D PROOF-ALLBASES).
Part 1: product formula (C10 Lemma 2.1), the model identity for chi_J, and the exact inversion (S3 Lemma 2.2 / D)
        at b = 6, 10, 12, 15 with small w, I = {0..m-1}, values padded to w digits.
Part 2: TV(law of s_b(P(n)), edge-aware model) as the number D of edge digits grows."""
import sys, cmath, math
from fractions import Fraction

def e(x):
    return cmath.exp(2j * math.pi * x)

_cache = {}
def phi1(t, b):
    # (1/b) sum_{d<b} e(-d t); t a Fraction, 1-periodic so cache on t mod 1
    key = (t % 1, b)
    r = _cache.get(key)
    if r is None:
        r = sum(e(-d * key[0]) for d in range(b)) / b
        _cache[key] = r
    return r

def mu(y, b):
    return phi1(-y, b)

def digits(N, b, w):
    out = []
    for _ in range(w):
        out.append(N % b)
        N //= b
    return out

def part1(b, P, m, D):
    vals = [P(n) for n in range(m)]
    w = len(digits(P(m), b, 1000)) if False else 0
    N = P(m)
    w = 0
    while N:
        N //= b
        w += 1
    assert max(vals) < b ** w and min(vals) >= 0
    W = b ** w
    E = list(range(D)) + list(range(w - D, w))
    Mi = list(range(D, w - D))
    Mp = len(Mi)
    Z = []
    for h in range(W):
        Z.append(sum(e(Fraction(h * v, W) % 1) for v in vals) / m)
    dig = [digits(v, b, w) for v in vals]
    sP = [sum(dg) for dg in dig]
    sedge = [sum(dg[i] for i in E) for dg in dig]
    nth = w * (b - 1) + 1
    thetas = [Fraction(k, nth) for k in range(nth)]
    # local factor tables: phi1(b^i alpha - c) depends on (b^i h mod W)
    err_prod = 0.0
    err_model = 0.0
    chimod = []
    for th in thetas:
        # true chi
        direct = sum(e(th * s) for s in sP) / m
        four = 0
        for h in range(W):
            if abs(Z[h]) < 1e-15:
                continue
            pr = 1
            for i in range(w):
                pr *= phi1(Fraction((b ** i) * h, W) - th, b)
            four += pr * Z[h]
        err_prod = max(err_prod, abs(direct - four))
        cm = 0
        for J in range(b - 1):
            xJ = Fraction(J, b - 1)
            muJ = mu(th - xJ, b)
            directJ = muJ ** Mp * sum(e((th - xJ) * se) * e(Fraction(J * v, b - 1)) for se, v in zip(sedge, vals)) / m
            fourJ = 0
            for h in range(W):
                if abs(Z[h]) < 1e-15:
                    continue
                pr = 1
                for i in E:
                    pr *= phi1(Fraction((b ** i) * h, W) - th, b)
                for i in Mi:
                    pr *= muJ * phi1(Fraction((b ** i) * h, W) - xJ, b)
                fourJ += pr * Z[h]
            err_model = max(err_model, abs(directJ - fourJ))
            cm += fourJ
        chimod.append(cm)
    # inversion: int_0^1 chimod(theta) e(-theta s) dtheta = (1/nth) sum_k chimod(k/nth) e(-k s/nth)
    U = Udist(b, Mp)
    err_inv = 0.0
    for s in range(w * (b - 1) + 1):
        lhs = sum(c * e(-th * s) for c, th in zip(chimod, thetas)) / nth
        rhs = 0
        for se, v in zip(sedge, vals):
            if (v - s) % (b - 1) == 0:
                k = s - se
                if 0 <= k < len(U):
                    rhs += U[k]
        rhs = (b - 1) * rhs / m
        err_inv = max(err_inv, abs(lhs - rhs))
    print(f"part1 b={b} w={w} m={m} D={D} M'={Mp}: product-formula err {err_prod:.2e}, chi_J model err {err_model:.2e}, "
          f"inversion err {err_inv:.2e}", flush=True)

def Udist(b, N):
    # exact law of the sum of N uniform digits, as Fractions -> float
    dist = [1]
    for _ in range(N):
        new = [0] * (len(dist) + b - 1)
        for i, c in enumerate(dist):
            if c:
                for d in range(b):
                    new[i + d] += c
        dist = new
    tot = b ** N
    return [c / tot for c in dist]

def part2(b, P, m, Ds, name):
    vals = [P(n) for n in range(m)]
    N = P(m)
    w = 0
    while N:
        N //= b
        w += 1
    law = {}
    dig = []
    for v in vals:
        dg = digits(v, b, w)
        dig.append(dg)
        s = sum(dg)
        law[s] = law.get(s, 0) + 1
    out = []
    for D in Ds:
        E = list(range(D)) + list(range(w - D, w))
        Mp = w - 2 * D
        U = Udist(b, Mp)
        cnt = {}
        for v, dg in zip(vals, dig):
            key = (v % (b - 1), sum(dg[i] for i in E))
            cnt[key] = cnt.get(key, 0) + 1
        model = [0.0] * (w * (b - 1) + 1)
        for (res, se), c in cnt.items():
            for k, u in enumerate(U):
                s = se + k
                if (s - res) % (b - 1) == 0:
                    model[s] += (b - 1) * c * u / m
        tv = 0.5 * sum(abs(law.get(s, 0) / m - model[s]) for s in range(len(model)))
        out.append(f"D={D}:{tv:.4f}")
    print(f"part2 b={b} {name} m={m} w={w}: TV " + " ".join(out), flush=True)

if __name__ == '__main__':
    which = sys.argv[1]
    if which == '1':
        part1(6, lambda n: n ** 3, 19, 1)
        part1(6, lambda n: 2 * n * n + n + 3, 60, 1)
        part1(10, lambda n: n * n + 1, 31, 1)
        part1(12, lambda n: n ** 3, 11, 1)
        part1(15, lambda n: 3 * n * n + 2, 18, 1)
    else:
        for b, m in ((10, 200000), (12, 200000), (15, 200000), (6, 200000)):
            part2(b, lambda n: n ** 3, m, [0, 1, 2, 3, 4], 'n^3')
            part2(b, lambda n: 2 * n * n + n + 3, m, [0, 1, 2, 3, 4], '2n^2+n+3')
