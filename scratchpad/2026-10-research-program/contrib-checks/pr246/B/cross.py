#!/usr/bin/env python3
# Cross-check of the grouped computation against direct enumeration, tiny sizes,
# hypotheses NOT required (identities only). Usage: cross.py SEED NCASES
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from own import legal_case, brute, grouped, brute_H, word_count, block_classes

seed, ncases = int(sys.argv[1]), int(sys.argv[2])
rng = random.Random(seed)
shapes = [(3, 1, 1, 0), (5, 1, 1, 1), (4, 1, 2, 0), (3, 2, 1, 0), (3, 2, 1, 1), (5, 2, 1, 0),
          (3, 2, 2, 0), (3, 4, 1, 0), (5, 3, 1, 1), (2, 3, 1, 0), (5, 6, 1, 0), (7, 2, 1, 1),
          (3, 2, 3, 0), (4, 3, 1, 0), (5, 4, 1, 0), (7, 4, 1, 0)]
bad = 0
done = 0
neq = 0
for i in range(ncases):
    p, R, n, j0 = shapes[i % len(shapes)]
    try:
        cs = legal_case(p, R, n, j0, rng)
    except RuntimeError:
        continue
    S = cs.S_list()
    if not S:
        continue
    T = 2 * (n + 1)
    # mass of the draw
    m1 = brute(cs, None, None, (), 'draw')
    m2 = grouped(cs, None, None, (), 'draw')
    if m1 != m2:
        bad += 1
        print("MASS", p, R, n, j0, m1, m2)
    z = rng.choice(S)
    f = rng.randrange(0, n + 2)
    F = set(rng.sample(S, min(f, len(S))))
    if rng.random() < 0.8:
        F.add(z)
    for slot in (0, 1):
        for mode in ('draw', 'prop'):
            for al in (False, True):
                a = brute(cs, slot, z, F, mode, al)
                g = grouped(cs, slot, z, F, mode, al)
                if a != g:
                    bad += 1
                    print("EV", p, R, n, j0, slot, mode, al, a, g)
        if (p * R) ** (n + 1) <= 5000:
            H = brute_H(cs, slot, z, F)
            M = grouped(cs, slot, z, F, 'prop')
            if M * p ** T != H:
                bad += 1
                print("H", p, R, n, j0, slot, H, M * p ** T)
            # mutant: cube slot WITHOUT exchanging the classes (square word counted first, ending in z)
            if slot == 1:
                H0 = brute_H(cs, 0, z, F)
                if H0 != H:
                    neq += 1
    for e in (n, n + 1):
        for a in range(R ** e):
            if word_count(cs, a, e, True) != word_count(cs, a, e, False):
                bad += 1
                print("W", p, R, n, e, a)
    done += 1
print("seed", seed, "cases", done, "disagreements", bad, "cube-unexchanged differs in", neq)
