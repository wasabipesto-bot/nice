# Referee B, pull request 338: the first sizes with p >= 4 where rectangle's hypotheses might meet:
# (p, Q) = (4, 25), b = 100, s = 10 (N ~ 9.4e5) and (5, 22), b = 110, s = 11 (N ~ 1.2e5).
# (1) lowerCount with L >= 1: best hitting set of 3s digits at a few xi (heuristic; 0 survivors = exact failure).
# (2) admissible eta (C4.41 Pick.lean) counted: all eta for (4, 25); a seeded sample of 200000 for (5, 22).
import sys, random, time
from fractions import Fraction as F
from math import gcd
sys.path.insert(0, '.')
import lower
lower.MAX_POINTS = 600000     # size limit for this run

def low(b, y, s):
    return [y*y // b**i % b for i in range(s)] + [y**3 // b**i % b for i in range(s)]

def admissible(p, Q, s, eta):
    b = p*Q; L = low(b, Q**s*eta, s); E = set(L)
    if gcd(p, 3*eta*eta) != 1 or len(E) != len(L): return False
    bins = {}
    for d in E: bins[d % Q] = bins.get(d % Q, 0) + 1
    return max(bins.values()) <= p // 2

t0 = time.time()
with open(sys.argv[1], 'w') as out:
    for (p, Q, xis) in [(5, 22, [F(0), F(1, 2), F(1, 3)]), (4, 25, [F(0), F(1, 2)])]:
        lower.run(p*Q, p, xis, 2 if p == 5 else 1, out)
        s = p*Q // 10
        if p**s <= 2*10**6:
            etas = range(p**s); tag = 'all'
        else:
            rng = random.Random(p*Q); etas = [rng.randrange(p**s) for _ in range(200000)]; tag = 'sample of 200000'
        n = sum(1 for e in etas if admissible(p, Q, s, e))
        out.write(f'(p,Q)=({p},{Q}) b={p*Q} s={s}: admissible eta {n} ({tag} of {p**s})\n'); out.flush()
    out.write(f'done in {time.time() - t0:.0f} s\n')
