# Referee A, PR 336: exact checks of the parent-area identity, its conventions and mutants.
# Standard library only; exact rationals. A complex number is a pair of Fractions.
from fractions import Fraction as F
from math import floor
import sys

LIMIT_L = 200  # size limit: finest grid side count

def g(i, j):
    # nonconstant, non-affine complex child values; never makes a parent sum vanish (checked below)
    return (F(i * i + 3 * j + 7, 11), F(i * j - 2 * i + 5, 13))

def make_phi(L, outside=(F(10**6), F(-10**6))):
    # flat at level L on [0,1)^2; arbitrary values outside
    def phi(z):
        x, y = z
        if 0 <= x < 1 and 0 <= y < 1:
            return g(floor(L * x), floor(L * y))
        return outside
    return phi

def add(p, q): return (p[0] + q[0], p[1] + q[1])
def sc(p, a): return (p[0] * a, p[1] * a)

def overlaps_1d(lo, hi, L):
    # list of (k, length) with length = |[lo,hi) ∩ [k/L,(k+1)/L)| > 0, k over the whole square
    out = []
    for k in range(L):
        a = max(lo, F(k, L)); b = min(hi, F(k + 1, L))
        if b > a:
            out.append((k, b - a))
    return out

def area_integral(P, u, L, gfun):
    # exact integral over tile P u of the function g(floor(Lx), floor(Ly)) by interval intersection
    ox = overlaps_1d(F(u[0], P), F(u[0] + 1, P), L)
    oy = overlaps_1d(F(u[1], P), F(u[1] + 1, P), L)
    tot = (F(0), F(0)); area = F(0)
    for kx, lx in ox:
        for ky, ly in oy:
            tot = add(tot, sc(gfun(kx, ky), lx * ly)); area += lx * ly
    return tot, area

def average(P, b, phi, u):
    # C4.88's average: (sum over a in range b x range b of phi(point (P*b) (a + b*u))) / b^2
    s = (F(0), F(0))
    for a1 in range(b):
        for a2 in range(b):
            s = add(s, phi((F(a1 + b * u[0], P * b), F(a2 + b * u[1], P * b))))
    return sc(s, F(1, b * b))

def address(P, z): return (max(floor(P * z[0]), 0), max(floor(P * z[1]), 0))  # Int.toNat of floor

def insq(z): return 0 <= z[0] < 1 and 0 <= z[1] < 1

stats = dict(parents=0, corners=0, ident_ok=0, area_ok=0, mut_1overP_fail=0, mut_child_fail=0,
             mut_neighbour_fail=0, mut_neighbour_cases=0, left_boundary_fail=0, left_boundary_cases=0,
             zero_parent_sum=0, torus_ok=0, torus_pts=0)
for b in range(2, 6):
    for m in range(1, 4):
        P, L = b ** (m - 1), b ** m
        assert L <= LIMIT_L
        phi = make_phi(L)
        means = {}
        for u1 in range(P):
            for u2 in range(P):
                u = (u1, u2)
                I, A = area_integral(P, u, L, g)
                stats['parents'] += 1; stats['corners'] += b * b
                if A == F(1, P * P): stats['area_ok'] += 1
                mean = sc(I, 1 / A)
                means[u] = mean
                av = average(P, b, phi, u)
                if av == (0, 0): stats['zero_parent_sum'] += 1
                if mean == av: stats['ident_ok'] += 1
                if sc(I, F(P)) != av: stats['mut_1overP_fail'] += 1      # normalise by 1/P
                if sc(I, F(L * L)) != av: stats['mut_child_fail'] += 1  # normalise by child area
        for u, mu in means.items():
            if u[0] + 1 < P:
                stats['mut_neighbour_cases'] += 1
                if average(P, b, phi, (u[0] + 1, u[1])) != mu: stats['mut_neighbour_fail'] += 1
        if P > 1:
            # a point on the first internal vertical boundary: floor sends it to parent (1,0)
            z = (F(1, P), F(0))
            stats['left_boundary_cases'] += 1
            assert address(P, z) == (1, 0)
            if means[(0, 0)] != means[(1, 0)]: stats['left_boundary_fail'] += 1
        # at_torus: differenceTest b m phi z = phi z - average(P,b,phi,address P z) versus phi z - mean
        pts = [(F(0), F(0)), (F(1, P), F(0)), (F(P - 1, P), F(P - 1, P)), (1 - F(1, 10**9), 1 - F(1, 10**9)),
               (F(1, L), F(2, L)), (F(L - 1, L), F(0)), (F(3, 7), F(5, 11))]
        for z in [p for p in pts if insq(p)]:
            u = address(P, z)
            dt = add(phi(z), sc(average(P, b, phi, u), -1))
            at = add(phi(z), sc(means[u], -1))
            stats['torus_pts'] += 1
            if dt == at: stats['torus_ok'] += 1
for k, v in stats.items():
    print(k, v)

# Mutant: phi flat only at a level Lp that P*b does not divide into (b=2, P=1, Lp=3; b=3, P=3, Lp=6 etc.)
print("flat at a non-multiple level (identity must fail):")
for (b, m, Lp) in [(2, 1, 3), (3, 2, 6), (2, 2, 6), (4, 1, 6)]:
    P = b ** (m - 1)
    phi = make_phi(Lp)
    fails = 0
    for u1 in range(P):
        for u2 in range(P):
            I, A = area_integral(P, (u1, u2), Lp, g)
            if sc(I, 1 / A) != average(P, b, phi, (u1, u2)): fails += 1
    print(f"  b={b} P={P} flat level {Lp}: {fails} of {P*P} parents fail")

# Mutant: b = 1 (one child = the parent): identity holds
for P in (1, 2, 5):
    phi = make_phi(P)
    ok = all(sc(area_integral(P, (u1, u2), P, g)[0], P * P) == average(P, 1, phi, (u1, u2))
             for u1 in range(P) for u2 in range(P))
    print(f"b=1, P={P}: identity holds on every parent: {ok}")

# b = 0 in Lean: average P 0 = (empty sum)/0 = 0, Flat(P*0)=Flat 0 makes phi constant on the square
print("b=0: Lean average is 0; mean of a constant c is c: identity false unless c = 0 (hypothesis hb needed)")

# Mutant m = 0 in at_torus: P = b^(0-1) = b^0 = 1 in N, Flat(b^0) = Flat 1: phi constant on the square.
for b in (2, 3):
    phi = make_phi(1)
    I, A = area_integral(1, (0, 0), 1, g)
    mean = sc(I, 1 / A)
    z = (F(2, 5), F(3, 7))
    dt = add(phi(z), sc(average(1, b, phi, (0, 0)), -1))
    at = add(phi(z), sc(mean, -1))
    print(f"m=0, b={b}: differenceTest = {dt}, right side = {at}, equal: {dt == at}  (mutant cannot fail: room)")

# Closed tiles: a point on an internal child edge lies in two closed children (disjointness fails),
# and flatness on a closed child fails at its top/right edge.
b, P = 2, 1; L = 2
def closed_side(q, j, x): return F(j, q) <= x <= F(j + 1, q)
z = (F(1, 2), F(1, 4))
owners = [(a1, a2) for a1 in range(b) for a2 in range(b)
          if closed_side(L, a1, z[0]) and closed_side(L, a2, z[1])]
phi = make_phi(L)
print(f"closed children containing {z}: {owners}; phi there {phi(z)} vs corner of child (0,0) {phi((F(0),F(0)))}")
