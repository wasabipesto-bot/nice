# Sweep of the two nearest rows outside the eleven: (g,Q,|tau|) = (4,1,24) and (9,1,81), all roots, many moduli 1e9..1e10.
import sys, random
sys.path.insert(0, '.')
from gen import factor, solve, classof, primes_near, okP, admissible, factor_from
from math import gcd
random.seed(int(sys.argv[1])); NM = int(sys.argv[2]); LO = float(sys.argv[3])
seen = set()
for (g, Q, T, Gs) in [(4, 1, 24, (4, 8, 12, 28, 44, 52)), (9, 1, 81, (9, 36, 63, 99, 117)), (3, 1, 18, (3, 12, 21)), (9, 1, 108, (9, 36))]:
    for i in range(NM):
        G = Gs[i % len(Gs)]; size = 10 ** (LO + (9 - LO) * random.random())
        P = primes_near(int(size / G), okP, 1)[0]; m = G * P
        if not admissible(m): continue
        fac = factor_from(factor(m), g)
        for tau in (T, -T):
            for x in solve(Q, tau, g * m, fac, 40):
                if x < m and gcd(m, x * x) == g and (m, x) not in seen:
                    if classof(m, x)[2]: continue
                    seen.add((m, x)); print(m, x, 0, '%dP:near:g%d:Q%d:tau%d' % (G, g, Q, tau)); sys.stdout.flush()
