# Referee A, pull request 306: exact checks of the address, residual, multiplicity, cancellation and
# variance steps, the area-average identity, the unaligned mesh, and the exponent arithmetic of split_gap.
# Standard library only; exact rationals throughout; complex values as pairs of Fractions.
import sys
from fractions import Fraction as Q
from itertools import product
from math import floor, ceil

LIMIT_NODES = 20000          # size limit: no mesh with more than this many nodes is built
out = []
def say(s):
    out.append(s); print(s)

def nodes(n):
    return product(range(n), repeat=2)

def csub(z, w): return (z[0] - w[0], z[1] - w[1])
def cn2(z): return z[0] * z[0] + z[1] * z[1]

# ---- 1. floor identities -------------------------------------------------------------
cnt = 0
for P in range(1, 8):
    for r in range(1, 8):
        for v in range(0, 12):
            for i in range(r):
                x = Q(i + r * v, P * r)
                assert floor(P * x) == v
                cnt += 1
say(f"floor_at: floor(P*(i+r*v)/(P*r)) = v on {cnt} exact cases (P,r <= 7, v <= 11, 0 <= i < r): no failure")
cnt = 0
for P in range(1, 6):
    for b in range(1, 6):
        for r in range(1, 5):
            q = P * b * r
            for x in range(q):
                X = Q(x, q)
                fine = floor(P * b * X); par = floor(P * X)
                assert fine == x // r and par == x // (b * r) and par == fine // b
                cnt += 1
say(f"coarsen/address: on the mesh P*b*r, fine floor = x//r, parent floor = x//(b*r) = (fine floor)//b on {cnt} nodes")
# coarsen for arbitrary (also negative) reals: floor(Pb x)//b == floor(P x)
cnt = 0
for P in range(1, 5):
    for b in range(1, 5):
        for num in range(-60, 61):
            for den in (1, 2, 3, 7, 11):
                X = Q(num, den * P * b)
                assert floor(P * b * X) // b == floor(P * X)
                cnt += 1
say(f"coarsen: floor(P*b*x) // b = floor(P*x) (integer floor division) on {cnt} rationals including negative x")

# ---- 2. residual on aligned meshes ------------------------------------------------------
units = [(Q(1), Q(0)), (Q(0), Q(1)), (Q(-1), Q(0)), (Q(0), Q(-1)), (Q(3, 5), Q(-4, 5)),
         (Q(1, 5), Q(2, 5)), (Q(-1, 3), Q(1, 7)), (Q(0), Q(0))]

def table(kind, P, b):
    n = P * b
    t = {}
    for x, y in nodes(n):
        if kind == "const": v = units[4]
        elif kind == "mixed": v = units[(3 * x + 5 * y + x * y + (x // b) * 2) % len(units)]
        elif kind == "balanced": v = units[(x % 2) * 2 + 0] if (y % 2 == 0) else units[(x % 2) * 2 + 1]
        elif kind == "skew": v = units[(x * x + 2 * y) % 7]
        t[x, y] = v
    return t

def phi_at(t, P, b, X, Y):
    # phi constant on half-open squares of side 1/(P b): value of the fine cell containing (X, Y)
    return t[floor(P * b * X), floor(P * b * Y)]

def average(t, P, b, u):
    s = [Q(0), Q(0)]
    for a in nodes(b):
        v = t[b * u[0] + a[0], b * u[1] + a[1]]   # value at the lower corner (b u + a)/(P b)
        s[0] += v[0]; s[1] += v[1]
    return (s[0] / (b * b), s[1] / (b * b))

def area_average(t, P, b, u):
    # integral over the parent [u/P, (u+1)/P)^2 of the piecewise constant phi, divided by the area:
    # cells are the products of the half-open intervals [k/(Pb), (k+1)/(Pb)); computed from their lengths
    s = [Q(0), Q(0)]
    for k1 in range(b * u[0], b * u[0] + b):
        for k2 in range(b * u[1], b * u[1] + b):
            lo1, hi1 = max(Q(k1, P * b), Q(u[0], P)), min(Q(k1 + 1, P * b), Q(u[0] + 1, P))
            lo2, hi2 = max(Q(k2, P * b), Q(u[1], P)), min(Q(k2 + 1, P * b), Q(u[1] + 1, P))
            area = (hi1 - lo1) * (hi2 - lo2)
            v = t[k1, k2]
            s[0] += v[0] * area; s[1] += v[1] * area
    A = Q(1, P * P)
    return (s[0] / A, s[1] / A)

cases = 0; total_nodes = 0; eq_one = 0; max_input = Q(0); nonreal_means = 0
for b in (1, 2, 3, 4):
    for m in (1, 2, 3):
        P = b ** (m - 1)
        if P * b > 27: continue
        for kind in ("const", "mixed", "balanced", "skew"):
            if kind == "balanced" and b % 2: continue
            t = table(kind, P, b)
            av = {u: average(t, P, b, u) for u in nodes(P)}
            for u in nodes(P):
                assert av[u] == area_average(t, P, b, u)          # corner mean == area average
                if av[u][0] != 0 and av[u][1] != 0: nonreal_means += 1
                # variance identity, complex data
                vs = [t[b * u[0] + a[0], b * u[1] + a[1]] for a in nodes(b)]
                lhs = sum(cn2(csub(v, av[u])) for v in vs) + b * b * cn2(av[u])
                assert lhs == sum(cn2(v) for v in vs)
            for r in (1, 2, 3, 5):
                q = P * b * r
                if q * q > LIMIT_NODES: continue
                hits = {}; psum = {u: [Q(0), Q(0)] for u in nodes(P)}; s2 = Q(0)
                for x, y in nodes(q):
                    X, Y = Q(x, q), Q(y, q)
                    u = (floor(P * X), floor(P * Y))               # address P z
                    f = csub(phi_at(t, P, b, X, Y), av[u])          # residual inside the square
                    # the sample formula: node r(bu+a)+j carries child(u,a) - average(u)
                    a = ((x // r) - b * u[0], (y // r) - b * u[1])
                    assert 0 <= a[0] < b and 0 <= a[1] < b
                    assert f == csub(t[b * u[0] + a[0], b * u[1] + a[1]], av[u])
                    assert cn2(f) <= 4
                    hits[(x // r, y // r)] = hits.get((x // r, y // r), 0) + 1
                    psum[u][0] += f[0]; psum[u][1] += f[1]
                    s2 += cn2(f)
                assert set(hits.values()) == {r * r} and len(hits) == (P * b) ** 2
                assert all(v == [0, 0] for v in psum.values())
                inp = s2 / (q * q)
                assert inp <= 1
                max_input = max(max_input, inp)
                if inp == 1: eq_one += 1
                if kind == "const": assert inp == 0
                cases += 1; total_nodes += q * q
say(f"aligned meshes: {cases} cases, {total_nodes} nodes (b = 1..4, m = 1..3, P = b^(m-1), r in 1,2,3,5): "
    f"sample formula, |f| <= 2, each child exactly r^2 nodes, every parent sum exactly 0, input <= 1; "
    f"corner mean == area average on every parent; variance identity exact; nonreal parent means seen: {nonreal_means}")
say(f"largest input mean square seen: {max_input}; cases with input exactly 1: {eq_one} (balanced tables, |phi| = 1, all parent means 0)")


# ---- 3. the unaligned mesh ---------------------------------------------------------------
# b = 2, one parent (P = 1), phi = 1 on the left half, -1 on the right half: f = phi (parent mean 0)
for q in (2, 3, 4, 5, 6, 7):
    s = sum((1 if Q(x, q) < Q(1, 2) else -1) for x, y in nodes(q))
    say(f"unaligned check b=2, P=1, mesh {q}: node mean of f = {Q(s, q * q)}"
        + ("  (mesh a multiple of P*b: zero)" if q % 2 == 0 else "  (mesh not a multiple of P*b)"))

# ---- 4. split_gap arithmetic -------------------------------------------------------------
# hypotheses: gamma > 0, 100 gamma < min(c, 1 - 4c), ceil(100/gamma) <= i; m = floor(c i)
worst = None
for c in (Q(1, 5), Q(1, 6), Q(1, 10), Q(21, 100), Q(3, 20), Q(1, 50)):
    lim = min(c, 1 - 4 * c)
    for gnum in (1, 2, 5, 10, 19, 99, 199, 1999):
        g = lim * Q(gnum, gnum + 1) / 100            # 100 g < lim
        i0 = ceil(Q(100) / g)
        for i in (i0, i0 + 1, i0 + 7, 2 * i0):
            m = floor(c * i)
            assert m >= 1
            e = 2 - Q(4 * m, 3)
            assert e <= -10 * g * i
            ratio = e / (g * i)                       # exponent in units of gamma*i
            if worst is None or ratio > worst[0]: worst = (ratio, c, g, i, m)
say(f"split_gap on 192 exact parameter points: m >= 1 and 2 - 4m/3 <= -10*gamma*i everywhere; "
    f"largest (2 - 4m/3)/(gamma*i) seen = {float(worst[0]):.4f} (c = {worst[1]}, gamma = {worst[2]}, i = {worst[3]}, m = {worst[4]})")
# smallest sizes: min(c, 1-4c) <= 1/5, so gamma < 1/500, ceil(100/gamma) >= 50001, b >= 10*d >= 10*i
say("range: min(c,1-4c) <= 1/5 (at c = 1/5) gives gamma < 1/500, i >= ceil(100/gamma) >= 50001, b >= 10*floor(b/10) >= 10*i >= 500010")

with open("exact_checks.out", "w") as fh:
    fh.write("\n".join(out) + "\n")
