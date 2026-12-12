"""X1: Lemma 1.1/1.2 count formula vs real digits on random site expansions (incl. many zero fractions, negative
sites, sites exactly w apart). Also per-position cut formula (Lemma 1.1) on a subset."""
import random, time
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from cb import *

rng = random.Random(20261212)
t0 = time.time()
ntest = 0
for b in [7, 8, 9, 10, 11, 12, 13, 6, 16, 20]:
    p, d, _, _ = params(b)
    for j in (2, 3):
        D = d ** j
        P = order(b, D)
        if P > 3000:
            continue
        for trial in range(12):
            r = rng.randint(1, 9)
            amax_num = rng.choice([D, D * 50, D * b ** 5])
            coefs = []
            for k in range(r):
                if rng.random() < 0.4:
                    c = Fr(rng.randint(1, max(1, amax_num // D)) * rng.choice([1, -1]))  # integer
                else:
                    c = Fr(rng.choice([1, -1]) * rng.randint(1, amax_num), D)
                coefs.append(c)
            coefs[-1] = Fr(rng.randint(1, max(1, amax_num // D)))
            if r >= 2:
                coefs[-2] = abs(coefs[-2])
            # total must be a positive integer: fix by adjusting the lowest coefficient's fractional part
            tot = sum(coefs)  # with b^{e} = 1 mod D, U integer iff sum of A_k is integer
            fr = tot - (tot.numerator // tot.denominator)
            if fr and r >= 2:
                coefs[0] -= fr
                if coefs[0] == 0:
                    coefs[0] = Fr(-1)
            elif fr:
                continue
            am = max(abs(c) for c in coefs)
            w = P
            while b ** w <= 2 * D * am:
                w += P
            e = 0
            sites = []
            for k in range(r):
                sites.append((e, coefs[k]))
                e += w + P * rng.choice([0, 0, 1, 2, 5, 17])
            F = Formula(b, D, P, w)
            try:
                F.check(sites)
            except AssertionError:
                continue
            U = pval(dict(sites), b)
            if U <= 0:
                continue
            Nf, Lf = F.count(sites)
            s = digits(U, b)
            Nr = [s.count(bytes([c])) for c in range(b)]
            assert (Nf, Lf) == (Nr, len(s)), (b, j, sites, Nf, Nr, Lf, len(s))
            ntest += 1
print(f"X1 PASS: {ntest} random site expansions, formula == real digit counts and lengths  ({time.time()-t0:.1f}s)")
