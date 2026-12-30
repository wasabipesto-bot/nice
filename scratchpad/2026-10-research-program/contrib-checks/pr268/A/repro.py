# Referee A, PR 268: reproduce the notes' control numbers with own code (from the recorded definitions).
import resource
from fractions import Fraction as F
from itertools import product

resource.setrlimit(resource.RLIMIT_CPU, (240, 240))

def words_checks(p, R, n=3):
    b = p*R
    paths = [tuple(range(1, 9)), tuple(R*k for k in range(1, 9)), (0, 0, 1, 2, 3, 2, 0, 2)]
    checks = changed = 0; worst = F(0); bound_ok = True; def_ok = True
    for E, c in ((1, 1), (R, 4)):
        mod = R**n * E
        for a in range(mod):
            X = range(a, b**n, mod)
            clean = [tuple(x // b**q % b for q in range(n)) for x in X]
            clean = [t for t in clean if len(set(t)) == n]
            dfc = 1 - F(len(clean), len(X))
            def_ok &= dfc <= F(n*n*c, p)
            M = c  # family coefficient c (1 ordinary, 4 narrow) as in the notes' check
            for d in paths:
                for i in range(5):
                    gone = set(d[:2*i]) | {0}
                    hit = sum(1 for t in clean if not (set(t) & gone))
                    val = F(hit, len(X))
                    if val != (F(hit, len(clean)) if clean else 0):
                        changed += 1
                    dev = val - (1 - F(2*i, b))**n
                    bnd = dfc + F(n*M, p) + i*F(2*n*(M+1), p)
                    bound_ok &= abs(dev) <= bnd
                    checks += 1
    return checks, changed, bound_ok, def_ok

for R in (1, 2):
    print("words p=17 n=3 R=%d: checks %d, changed by renormalised denominator %d, deviation bound %s, deficit<=n^2c/p %s" % ((R,) + words_checks(17, R)))

# weighted test with deadlines (0,1,4), atoms (u,u+1,u+2), u < p, weight 1/(2p) each, p=17, R=2
p, R = 17, 2; b = p*R; due = (0, 1, 4)
vals = []
for d in (tuple(range(1, 9)), tuple(range(8, 0, -1))):
    i = 4
    ok = 0
    for u in range(p):
        a = (u, u+1, u+2)
        if all(x != 0 and x not in d[:2*min(i, t)] for x, t in zip(a, due)):
            ok += 1
    vals.append(F(ok, 2*p))
print("deadlines (0,1,4) at i=4, two orders:", vals)
# signed pairs at t = log 2: e^{t*dev}+e^{-t*dev} with dev 0 (vacant) and -1 (empty ordinary)
print("signed pairs at log 2:", F(2)**0 + F(2)**0, F(2)**-1 + F(2)**1)

# path classes: (p,R,i) in (5,2,2),(7,2,2),(17,1,1): all letter sequences of length 2i
tot = surv = cap = illegal = 0
for p, R, i in ((5, 2, 2), (7, 2, 2), (17, 1, 1)):
    b = p*R
    for d in product(range(b), repeat=2*i):
        tot += 1
        if 0 in d or len(set(d)) < len(d):
            illegal += 1; continue
        cnt = [0]*R
        for x in d: cnt[x % R] += 1
        if max(cnt) > p // 2:
            cap += 1
        else:
            surv += 1
print("ordered paths", tot, "surviving", surv, "legal over cap", cap, "illegal", illegal)
