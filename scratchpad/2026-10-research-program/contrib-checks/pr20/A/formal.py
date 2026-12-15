# Referee A, PR 20: formal (exact rational) check of the bulk upper fractions (5) with the repunit d,
# for state lists built by the §2 recipe (alternating h_a, h_a+1 within digit groups) and also random lists.
from fractions import Fraction as Fr
import random, sys
from collections import defaultdict

def mul(A, B):
    C = defaultdict(Fr)
    for ea, ca in A.items():
        for eb, cb in B.items():
            C[ea+eb] += ca*cb
    return {e: c for e, c in C.items() if c != 0}

def run(b, m, recipe, seed):
    random.seed(seed)
    p = b-1; q = p
    L = 6*p+1; d = (b**L-1)//p
    V = 100000; x = [0] + [20000 + 37*j for j in range(1, q+1)] + [V]
    assert x[q] < 2*x[1] and 3*x[q] < V
    # h_a
    hs = []
    for a in range(b):
        base = a*(b**L - b**3)//p
        r = next(r for r in range(p, 2*p) if (base+r) % p == 0)
        N = base + r
        hs.append((N//p)*pow(2, -1, d) % d)
    lists = []
    for l in range(q+1):
        if recipe:
            # group sizes: positive even, summing to m, arbitrary (exact counts are not the point here)
            sizes = [2]*b; rest = (m - 2*b)//2
            for _ in range(rest): sizes[random.randrange(b)] += 2
            lst = []
            for a in range(b):
                lst += [hs[a] if t % 2 == 0 else (hs[a]+1) % d for t in range(sizes[a])]
        else:
            lst = [random.randrange(d) for _ in range(m)]
        assert len(lst) == m
        lists.append(lst)
    z = [[sum(lists[j][r]-lists[j-1][r] for r in range(i+1)) % d for j in range(q+1)] for i in range(m)]
    D = [[None] + [-2*d + z[i][j] for j in range(1, q+1)] for i in range(m)]
    C = [d + (lists[0][i] - sum(z[i-1][j] for j in range(1, q+1)) * (1 if i >= 1 else 0)) % d for i in range(m)]
    Hc = random.randrange(p) if p > 1 else 0
    n0 = defaultdict(Fr)
    for e, c in [((m+1)*V, Fr(1, d)), (V, Fr(1, d)), (m*V, Fr(-1, d)), (0, Fr(-1, d))]:
        n0[e] += c
    for i in range(m):
        n0[i*V] += C[i]
        for j in range(1, q+1):
            n0[i*V + x[j]] += D[i][j]
    n0[(m+1)*V] += Hc
    n0 = {e: c for e, c in n0.items() if c != 0}
    assert n0[0] == C[0] - Fr(1, d) and n0[0] > 0
    # state formula check
    for i in range(m):
        for l in range(q+1):
            ci = C[i] + sum(D[i][j] for j in range(1, l+1)) + sum(D[i-1][j] for j in range(l+1, q+1) if i >= 1)
            assert (ci - lists[l][i]) % d == 0
    sq = mul(n0, n0); cu = mul(sq, n0)
    def upper(poly, pos):
        return sum((c for e, c in poly.items() if e > pos), Fr(0))
    nchk = 0; bad = 0; units = 0; cubechk = 0
    for beta in (0, 1):
        for i in range(2, m - (1 if beta == 1 else 0)):
            a = beta*m + i
            sites = sorted({e - a*V for e in sq if a*V <= e < (a+1)*V} | {V} | set(x))
            for lo, hi in zip(sites, sites[1:]):
                y = lo + 1  # a point strictly inside (lo, hi), not a site
                if y >= hi: continue
                l = max(j for j in range(q+1) if x[j] < y)
                f = upper(sq, a*V + y) % 1
                assert f == Fr(2*lists[l][i], d) % 1, (b, beta, i, y)
                assert f != 0
                nchk += 1
    kp = (1, 2, 1)
    for beta in (0, 1, 2):
        for i in range(3, m):
            a = beta*m + i
            sites = sorted({e - a*V for e in cu if a*V <= e < (a+1)*V} | {V} | set(x))
            for lo, hi in zip(sites, sites[1:]):
                y = lo + 1
                if y >= hi: continue
                l = max(j for j in range(q+1) if x[j] < y)
                f = upper(cu, a*V + y)
                xi = f * d * d
                assert xi.denominator == 1, (b, beta, i)
                assert (xi.numerator - 3*kp[beta]*(lists[l][i-1] - lists[l][i])) % d == 0, (b, beta, i, y)
                diff = (lists[l][i-1]-lists[l][i]) % d
                if diff in (1, d-1): units += 1
                cubechk += 1
    return nchk, cubechk, units

for b in (2, 3, 4):
    for recipe in (True, False):
        for m in (2*b + 4, 2*b + 8):
            print(b, recipe, m, run(b, m, recipe, 100*b + m), flush=True)
