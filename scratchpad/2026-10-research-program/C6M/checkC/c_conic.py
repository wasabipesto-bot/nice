# Referee C: exhaustive max over (alpha,beta,gamma) != 0 of |sum_{Q} e((alpha U + beta V + gamma a U^2)/p)| / sqrt p
import sys, cmath, math
for p in map(int, sys.argv[1:]):
    i2 = pow(2, p-2, p)
    tab = [cmath.exp(2j*math.pi*t/p) for t in range(p)]
    for (a, ap) in ((i2, i2), (i2, p-1), (p-1, i2), (p-1, p-1)):
        Q = [(U, V) for U in range(p) for V in range(p) if (ap*V*V - a*U*U) % p == 1]
        leg = pow(a*ap % p, (p-1)//2, p); leg = -1 if leg == p-1 else 1
        assert len(Q) == p - leg
        worst = 0.0
        for al in range(p):
            for be in range(p):
                base = [(al*U + be*V) % p for U, V in Q]; sq = [a*U*U % p for U, V in Q]
                for ga in range(p):
                    if al == be == ga == 0: continue
                    s = sum(tab[(x + ga*y) % p] for x, y in zip(base, sq))
                    worst = max(worst, abs(s))
        print(p, (a, ap), "#Q", len(Q), "max|S|/sqrt p = %.3f" % (worst/math.sqrt(p)))
