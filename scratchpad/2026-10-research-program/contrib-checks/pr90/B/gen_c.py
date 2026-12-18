# Targeted near-miss relations (outside the eleven classes) at 1e9 <= m < 1e10; referee B of PR 90.
# Usage: python3 -I gen_c.py SEED > jobs_c.txt ; lines "m x 0 TAG", ordered by priority.
import sys, random
sys.path.insert(0, '.')
from gen import factor, solve, classof, primes_near, okP, admissible, factor_from
from math import gcd
random.seed(int(sys.argv[1]))
REL = [(4,1,24),(9,1,81),(4,3,24),(9,1,108),(9,2,81),(3,1,18),(8,2,64),(7,2,49),(7,1,98),(4,1,32),(8,1,128),(9,3,54),(4,1,40),(3,2,9),(9,4,27),(3,1,27),(4,2,8)]
shapes = {4: [4, 8, 12, 28, 36, 44, 16*3], 9: [9, 36, 63, 27, 9*13], 3: [3, 12, 21, 3*13], 8: [8, 24, 56], 7: [7, 28, 21, 63]}
mods = []
for G in sorted(set(sum(shapes.values(), []))):
    for size in (1.05e9, 2.3e9):
        P = primes_near(int(size / G) + random.randrange(1000), okP, 1)[0]; mods.append((G * P, '%dP' % G))
mods += [(2**30, 'pow2'), (3**19, 'pow3'), (7*3*2**26, '7.2^i.3'), (2**10*3**13, 'smooth23'), (2**10*3**6*7**4, 'smooth237'), (7**11, 'pow7')]
mods = [(m, t) for m, t in mods if admissible(m)]
seen = set()
for (g, Q, T) in REL:
    for m, mt in mods:
        if m % g: continue
        fac = factor_from(factor(m), g)
        for tau in (T, -T):
            for x in solve(Q, tau, g * m, fac, 16):
                if x < m and gcd(m, x * x) == g and (m, x) not in seen:
                    gg, rel, inside = classof(m, x)
                    if inside: continue
                    seen.add((m, x)); print(m, x, 0, '%s:near:g%d:Q%d:tau%d' % (mt, g, Q, tau)); sys.stdout.flush()
