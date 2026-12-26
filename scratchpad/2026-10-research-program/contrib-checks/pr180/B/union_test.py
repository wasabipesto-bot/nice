#!/usr/bin/env python3
"""Referee B, PR 180: exact test of the union estimate of section 1 (own code, standard library only).

Setting (C4.25 section 3 / PR 180 section 1): f(z) = lam z^2 + beta z + gamma, lam > 0, selected integers z in a
half-open domain [0, V) with ||f(z)|| < eps < 1/2, R = sqrt(2 eps / lam), eps R <= 1/24. Cells cut from the left at
spacing 1/eps (J = max(1, ceil(V eps)) cells, the last clipped). In each cell, every line carrying a flat consecutive
triple (lattice points (z, round f(z)) collinear, triple inside the cell) gets two cover intervals of length R, one at
each end (first and last selected point of the cell lying on that line). Claims tested:
  C1  at most 6 lines per cell (so at most 12 J cover intervals);
  C2  every middle point of a flat consecutive triple lying inside one cell is covered;
  C3  for any union U of p closed intervals of total length V', the number of selected points in U not covered is
      at most 2 V' lam^(1/3) + 8 V' eps + 2 p + 2 J.
Mutants (must fail somewhere): M1 drop 2p; M2 drop 2J; M3 cover only the left end of each line;
M4 nonflat term with coefficient 1/4 instead of 2 and 8 -> 1.
Exact arithmetic: lam = 1/k^3 (so lam^(1/3) = 1/k), eps = r^2 lam / 2 (so R = r), all Fractions.
"""
import random, sys
from fractions import Fraction as Fr
from math import ceil, floor

def rnd(q):  # nearest integer, exact
    return floor(q + Fr(1, 2))

def run_instance(k, r, beta, gamma, V, subset_p, rng, stats, z0):
    lam = Fr(1, k ** 3); lam13 = Fr(1, k)
    R = Fr(r); eps = R * R * lam / 2
    assert eps < Fr(1, 2) and eps * R <= Fr(1, 24)
    S = []
    for z in range(V):
        v = lam * (z - z0) ** 2 + beta * (z - z0) + gamma
        d = v - rnd(v)
        if abs(d) < eps and (subset_p >= 1 or rng.random() < subset_p):
            S.append((z, rnd(v)))
    if len(S) < 3:
        return
    J = max(1, ceil(V * eps))
    cellw = 1 / eps
    def cell(z):
        return min(J - 1, floor(Fr(z) / cellw))
    flat_mid = []   # (index in S, cell or None if crossing)
    lines = {}      # (cell, slope, intercept) -> list of z
    crossing = 0
    for i in range(1, len(S) - 1):
        (z1, n1), (z2, n2), (z3, n3) = S[i - 1], S[i], S[i + 1]
        if Fr(n2 - n1, z2 - z1) == Fr(n3 - n2, z3 - z2):
            c1, c2, c3 = cell(z1), cell(z2), cell(z3)
            if c1 == c2 == c3:
                sl = Fr(n2 - n1, z2 - z1)
                lines.setdefault((c1, sl, n1 - sl * z1), None)
                flat_mid.append((i, c1))
            else:
                crossing += 1
                flat_mid.append((i, None))
    # lines per cell, endpoints from all selected points of the cell on the line
    cover, coverL = [], []
    percell = {}
    for (c, sl, ic) in lines:
        pts = [z for (z, n) in S if cell(z) == c and n == sl * z + ic]
        x0, x1 = min(pts), max(pts)
        cover += [(x0, x0 + R), (x1 - R, x1)]
        coverL += [(x0, x0 + R)]
        percell[c] = percell.get(c, 0) + 1
    mx = max(percell.values(), default=0)
    stats['maxlines'] = max(stats['maxlines'], mx)
    if mx > 6:
        stats['C1fail'].append((k, r, beta, gamma, V, mx))
    def covered(z, cv):
        return any(a <= z <= b for (a, b) in cv)
    for (i, c) in flat_mid:
        if c is not None and not covered(S[i][0], cover):
            stats['C2fail'].append((k, r, beta, gamma, V, S[i][0]))
    stats['flatmid'] += len(flat_mid); stats['crossing'] += crossing
    zs = [z for (z, n) in S]
    unc = [z for z in zs if not covered(z, cover)]
    uncL = [z for z in zs if not covered(z, coverL)]
    # unions
    unions = []
    unions.append([(z, z) for z in unc])                       # singletons on uncovered points
    runs, cur = [], []                                          # maximal runs of S-consecutive uncovered points
    for z in zs:
        if z in unc:
            cur.append(z)
        else:
            if cur: runs.append((cur[0], cur[-1])); cur = []
    if cur: runs.append((cur[0], cur[-1]))
    unions.append(runs)
    unions.append([(zs[0], zs[-1])])                            # everything
    for (i, c) in flat_mid:                                     # tight intervals around each flat triple
        if c is None:
            unions.append([(zs[i - 1], zs[i + 1])])
    unions.append([(zs[i - 1], zs[i + 1]) for (i, c) in flat_mid if c is None])
    for _ in range(20):                                         # random unions
        p = rng.randint(1, 12)
        U = []
        for _ in range(p):
            a = rng.randrange(V); w = rng.randrange(1, max(2, V // rng.choice([2, 5, 20, 100])))
            U.append((a, min(V - 1, a + w)))
        unions.append(U)
    for U in unions:
        if not U: continue
        p = len(U); Vp = sum(b - a for (a, b) in U)
        inU = [z for z in zs if any(a <= z <= b for (a, b) in U)]
        exc = sum(1 for z in inU if not covered(z, cover))
        excL = sum(1 for z in inU if not covered(z, coverL))
        nonflat = 2 * Vp * lam13 + 8 * Vp * eps
        bound = nonflat + 2 * p + 2 * J
        stats['unions'] += 1
        stats['maxratio'] = max(stats['maxratio'], Fr(exc) / bound)
        if exc > bound: stats['C3fail'].append((k, r, beta, gamma, V, U[:5], exc, bound))
        if exc > nonflat + 2 * J: stats['M1'] += 1
        if exc > nonflat + 2 * p: stats['M2'] += 1
        if excL > bound: stats['M3'] += 1
        if exc > Vp * lam13 / 4 + Vp * eps + 2 * p + 2 * J: stats['M4'] += 1

def main():
    seed = int(sys.argv[1]); n = int(sys.argv[2])
    rng = random.Random(seed)
    stats = dict(maxlines=0, C1fail=[], C2fail=[], C3fail=[], flatmid=0, crossing=0, unions=0,
                 maxratio=Fr(0), M1=0, M2=0, M3=0, M4=0, inst=0)
    for t in range(n):
        k = rng.randint(3, 80)
        rmax = int(k * 0.43)
        if rmax < 1: continue
        r = rng.randint(1, rmax)
        while Fr(r) ** 3 / (2 * k ** 3) > Fr(1, 24): r -= 1
        if r < 1: continue
        q = rng.choice([1, 2, 3, 5, 7, 12, 97])
        beta = Fr(rng.randrange(q), q) + (0 if rng.random() < 0.6 else Fr(rng.randint(-3, 3), rng.choice([1000, 10 ** 6, 10 ** 9])))
        gamma = 0 if rng.random() < 0.6 else Fr(rng.randrange(1000), 1000)
        eps = Fr(r * r, 2 * k ** 3)
        V = min(4000, int(rng.choice([1, 2, 3, 6, 12]) / eps) + rng.randint(0, 50))
        subset_p = 1 if rng.random() < 0.7 else rng.choice([0.5, 0.8])
        z0 = rng.randrange(V) if rng.random() < 0.5 else (ceil(rng.randint(1, 3) / eps) + rng.randint(-5, 5)) % V
        run_instance(k, r, beta, gamma, V, subset_p, rng, stats, z0)
        stats['inst'] += 1
    print('instances', stats['inst'], 'unions', stats['unions'], 'flat middles', stats['flatmid'],
          'crossing flat', stats['crossing'], 'max lines/cell', stats['maxlines'],
          'max exc/bound', float(stats['maxratio']))
    print('C1 fails', len(stats['C1fail']), stats['C1fail'][:3])
    print('C2 fails', len(stats['C2fail']), stats['C2fail'][:3])
    print('C3 fails', len(stats['C3fail']), stats['C3fail'][:3])
    print('mutant failures: M1 (no 2p)', stats['M1'], 'M2 (no 2J)', stats['M2'], 'M3 (left ends only)', stats['M3'],
          'M4 (weak nonflat)', stats['M4'])

main()
