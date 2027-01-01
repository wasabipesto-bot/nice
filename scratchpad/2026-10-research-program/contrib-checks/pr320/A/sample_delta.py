#!/usr/bin/env python3
# Referee A, PR 320: exact rational check, on actual grid samples, of
#  - `atom` (with `corner`): delta(g (x) f) == empirical( g(p(k)) * differenceTest b m (decode b m q f) (z) ),
#    differenceTest rebuilt from C4.88's definitions (residual (b^(m-1)) b, child corners point(b^m)(combine b u a));
#  - the use of `transfer`: delta(clean_F) == 2^(n+l) * (fair average over the Lean tree leaves of delta(g_c (x) f_c));
#  - mutants: m = 0 in `corner`/`atom`; independent leaves for the two words; forbidden set differing between terms.
# All arithmetic in Fractions; Lean's window Ico ceil(N/2 - xi) ceil(3N/4 - xi); floors componentwise.
import resource
from fractions import Fraction as Q
from itertools import product
from math import ceil, floor
resource.setrlimit(resource.RLIMIT_CPU, (600, 600))
MAXPTS = 400   # size limit per sample

def passv(k): return Q(1) if k == 0 else Q(2, 2**k)
def missv(k): return Q(1) if k == 0 else Q(0)
def ok(F, w): return len(set(w)) == len(w) and not (set(w) & F)
def clean(F, x, y): return 1 if (ok(F, x) and ok(F, y) and not (set(x) & set(y))) else 0

def window(N, xi):
    lo, hi = ceil(N / 2 - xi), ceil(3 * N / 4 - xi)
    assert hi - lo <= MAXPTS
    return range(lo, hi)

def addr(P, z): return (floor(P * z[0]), floor(P * z[1]))   # toNat: z in [0,1)^2 so nonnegative
def combine(L, u, a): return (a[0] + L * u[0], a[1] + L * u[1])

def digs(b, r, v):  # r base-b digits of nonneg integer v, most significant first, leading zeros kept
    return tuple((v // b**h) % b for h in reversed(range(r)))

def pmap_intended(b, r):
    return lambda k: tuple(d for pair in zip(digs(b, r, k[0]), digs(b, r, k[1])) for d in pair)
def qmap_intended(b, m):
    return lambda v: tuple(d for pair in zip(digs(b, m, v[0]), digs(b, m, v[1])) for d in pair)
def pmap_arbitrary(D, n, seed):
    return lambda k: tuple(D[(k[0] * 7919 + k[1] * 104729 + seed * 31 + h * 13) * 2654435761 % 2**32 % len(D)] for h in range(n)) if D else ()
def qmap_arbitrary(D, l, seed):
    return lambda v: tuple(D[(v[0] * 15485863 + v[1] * 32452843 + seed * 17 + h * 7) * 2246822519 % 2**32 % len(D)] for h in range(l)) if D else ()

def points(b, r, N, xi):
    R = b**r
    out = []
    for j in window(N, xi):
        t = (j + xi) / N
        c = (R * t * t, R * t**3)
        k = (floor(c[0]), floor(c[1]))
        z = (c[0] - k[0], c[1] - k[1])
        out.append((k, z))
    return out

def delta(b, m, pts, p, q, K, Kref=None):
    Kref = Kref or K
    mm = m - 1 if m >= 1 else 0          # Lean natural subtraction
    tot = Q(0)
    for k, z in pts:
        x = p(k); u = addr(b**mm, z)
        obs = K(x, q(addr(b**m, z)))
        ref = sum(Kref(x, q(combine(b, u, a))) for a in product(range(b), repeat=2)) / Q(b * b)
        tot += obs - ref
    return tot / len(pts)

def atom_rhs(b, m, pts, p, q, g, f):
    mm = m - 1 if m >= 1 else 0
    P = b**mm
    phi = lambda w: f(q(addr(b**m, w)))
    tot = Q(0)
    for k, z in pts:
        u = addr(P, z)
        avg = sum(phi((Q(combine(b, u, a)[0], P * b), Q(combine(b, u, a)[1], P * b)))
                  for a in product(range(b), repeat=2)) / Q(b * b)
        tot += g(p(k)) * (phi(z) - avg)
    return tot / len(pts)

def leaf_fns(D, F, c):
    def g(w):
        if not ok(F, w): return Q(0)
        v = Q(1)
        for d in D: v *= passv(w.count(d)) if c[d] == 0 else missv(w.count(d))
        return v
    def f(w):
        if not ok(F, w): return Q(0)
        v = Q(1)
        for d in D: v *= missv(w.count(d)) if c[d] == 0 else passv(w.count(d))
        return v
    return g, f

res = dict(samples=0, atom_bad=0, transfer_bad=0, nonzero_delta=0, boundary_hits=0,
           m0_atom_fail=0, m0_tested=0, indep_fail=0, Fmismatch_differs=0, obs_not_child=0)
configs = [(2, 0, 1), (2, 1, 1), (3, 1, 1), (3, 0, 2), (4, 1, 1), (2, 2, 1), (3, 1, 2)]
samples = [(Q(32), Q(0)), (Q(103, 2), Q(-1, 4)), (Q(64), Q(0)), (Q(40), Q(1, 3))]
for (b, r, m) in configs:
    D = list(range(b))
    for (N, xi) in samples:
        pts = points(b, r, N, xi)
        res['boundary_hits'] += sum(1 for k, z in pts if (b**m * z[0]).denominator == 1 or (b**m * z[1]).denominator == 1)
        res['obs_not_child'] += sum(1 for k, z in pts
                                    if addr(b**m, z) not in [combine(b, addr(b**(m - 1), z), a) for a in product(range(b), repeat=2)])
        maps = [(pmap_intended(b, r), qmap_intended(b, m), 2 * r, 2 * m)]
        for s in range(2):
            n, l = (s % 3), (1 + s)
            maps.append((pmap_arbitrary(D, n, s), qmap_arbitrary(D, l, s), n, l))
        maps.append((pmap_arbitrary(D, 0, 5), qmap_arbitrary(D, 0, 5), 0, 0))
        for Fbits in [0, 1, (1 << b) - 2]:
            F = frozenset(d for d in D if Fbits >> d & 1)
            for (p, q, n, l) in maps:
                res['samples'] += 1
                K = lambda x, y: clean(F, x, y)
                dc = delta(b, m, pts, p, q, K)
                if dc != 0: res['nonzero_delta'] += 1
                leaves = list(product((0, 1), repeat=b))
                acc = Q(0)
                for c in leaves:
                    g, f = leaf_fns(D, F, c)
                    d1 = delta(b, m, pts, p, q, lambda x, y: g(x) * f(y))
                    d2 = atom_rhs(b, m, pts, p, q, g, f)
                    if d1 != d2: res['atom_bad'] += 1
                    acc += d1
                if acc * 2**(n + l) / len(leaves) != dc: res['transfer_bad'] += 1
                # mutant: independent leaves for the two words
                gs = [leaf_fns(D, F, c)[0] for c in leaves]; fs = [leaf_fns(D, F, c)[1] for c in leaves]
                Gm = lambda x: sum(g(x) for g in gs) / len(leaves)
                Fm = lambda y: sum(f(y) for f in fs) / len(leaves)
                di = delta(b, m, pts, p, q, lambda x, y: Gm(x) * Fm(y)) * 2**(n + l)
                if di != dc: res['indep_fail'] += 1
                # mutant: forbidden set differing between observed and refreshed terms
                F2 = frozenset(D) - F
                dm = delta(b, m, pts, p, q, K, Kref=lambda x, y: clean(F2, x, y))
                if dm != dc: res['Fmismatch_differs'] += 1
                # mutant: m = 0 in corner/atom (one leaf suffices)
                g, f = leaf_fns(D, F, leaves[-1])
                ptsm0 = points(b, r + m, N, xi)
                res['m0_tested'] += 1
                if delta(b, 0, ptsm0, p, q, lambda x, y: g(x) * f(y)) != atom_rhs(b, 0, ptsm0, p, q, g, f):
                    res['m0_atom_fail'] += 1
    print((b, r, m), dict(res), flush=True)
# the forbidden-set mutant at its extreme: n = 0, l = 1, F_obs = empty, F_ref = all letters: value exactly 1
b, r, m = 3, 1, 1
pts = points(b, r, Q(32), Q(0))
q1 = qmap_arbitrary(list(range(b)), 1, 0)
v = delta(b, m, pts, lambda k: (), q1, lambda x, y: clean(frozenset(), x, y),
          Kref=lambda x, y: clean(frozenset(range(b)), x, y))
print("F-mismatch extreme value (n=0,l=1):", v)
print("FINAL", res)
