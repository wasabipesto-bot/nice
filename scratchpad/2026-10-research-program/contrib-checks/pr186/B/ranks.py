# PR 186 referee B: the two rank-averaging steps of the guide on random sets with holes and on adversarial
# (evenly spaced) sets, exact integers, with mutants that must fail.  Standard library only.
# (i) prefixes: X subset of [0, q], |X| = m, 1 <= t < m: among the floor((m-1)/t) consecutive spans of t ranks
#     (sharing endpoints) the smallest, d, has t <= d and d*m <= 2tq.            mutant: d*m <= tq
# (ii) columns: Y subset of [0, B), n = |Y|, p >= 2, 54p < n <= 81p: of the nine spans of 6p ranks from rank 0 one
#     has 9*span <= B; in its first and last 2p ranks the shortest of the p two-rank spans, delta, has 9 p delta <= B
#     (so n delta <= 9B); the middle triple (offsets 2p, 3p, 4p) has both gaps >= p; the three triples are in order.
#     mutants: 18 p delta <= B; 10*span <= B for the chosen gap.
import random

def prefixes(rng, N):
    tested = fails = mfails = 0
    for it in range(N):
        q = rng.randint(2, 10 ** rng.randint(1, 7))
        m = rng.randint(2, min(q + 1, 3000))
        if it % 3 == 0:  # evenly spaced (adversarial for the mutant)
            X = sorted(set(round(i * q / (m - 1)) for i in range(m)))
        else:
            X = sorted(rng.sample(range(q + 1), m))
        m = len(X)
        if m < 2: continue
        t = rng.randint(1, m - 1)
        g = (m - 1) // t
        d = min(X[(i + 1) * t] - X[i * t] for i in range(g))
        tested += 1
        if not (t <= d and d * m <= 2 * t * q): fails += 1
        if not (d * m <= t * q): mfails += 1
    return tested, fails, mfails

def columns(rng, N):
    tested = fails = 0; mut1 = mut2 = 0
    for it in range(N):
        p = rng.randint(2, 40)
        n = rng.randint(54 * p + 1, 81 * p)
        B = rng.randint(n, n * rng.choice([1, 2, 5, 50, 1000]))
        if it % 3 == 0:
            Y = sorted(set(i * B // n for i in range(n)))
        else:
            Y = sorted(rng.sample(range(B), n))
        if len(Y) != n: continue
        spans = [Y[(i + 1) * 6 * p] - Y[i * 6 * p] for i in range(9)]
        k = min(range(9), key=lambda i: spans[i]); r = k * 6 * p
        ok = 9 * spans[k] <= B
        d1 = min(Y[r + 2 * j + 2] - Y[r + 2 * j] for j in range(p))
        d2 = min(Y[r + 4 * p + 2 * j + 2] - Y[r + 4 * p + 2 * j] for j in range(p))
        ok = ok and 9 * p * d1 <= B and 9 * p * d2 <= B and n * d1 <= 9 * B and n * d2 <= 9 * B
        ok = ok and Y[r + 3 * p] - Y[r + 2 * p] >= p and Y[r + 4 * p] - Y[r + 3 * p] >= p
        tested += 1
        if not ok: fails += 1
        if not (18 * p * d1 <= B and 18 * p * d2 <= B): mut1 += 1
        if not (10 * spans[k] <= B): mut2 += 1
    return tested, fails, mut1, mut2

rng = random.Random(1862)
t, f, mf = prefixes(rng, 30000)
print(f"ranks (i) prefixes: tested {t}, failures {f}; mutant d*m<=tq fails in {mf}")
t, f, m1, m2 = columns(rng, 20000)
print(f"ranks (ii) columns: tested {t}, failures {f}; mutant 18p*delta<=B fails in {m1}; mutant 10*span<=B fails in {m2}")
