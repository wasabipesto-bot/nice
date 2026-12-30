# Referee A, PR 286: the band, the clipped sets, and the hinge (exceptional vs Resonant vs mode_off), exact.
# Coded from the compile reports' printed definitions, Lean's total division x/0 = 0 emulated.
import resource, sys
from fractions import Fraction as F
from math import floor, ceil
try:
    resource.setrlimit(resource.RLIMIT_AS, (2 << 30, 2 << 30))
except Exception:
    pass
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 40
assert KMAX <= 64  # size limit

def div(a, b):  # Lean's total division on reals
    return F(0) if b == 0 else F(a) / F(b)

def height(u, v):
    return max(abs(u), abs(v))

def box(K):  # 286 `box K`: Icc(-(K-1), K-1)^2, integer K >= 0
    r = range(-(K - 1), K)
    return {(a, b) for a in r for b in r}

def band(K):
    return box(2 * K) - box(K)

def near(x, rho):  # exists integer z with |x - z| <= rho (Fejer.Near / Resonance), exact
    return min(x - floor(x), ceil(x) - x) <= rho

def le_min_beta_invroot(d, beta, K):
    # d <= 2*min(beta, 1/D), D^3 = K, D > 0: d <= 2 beta and (d >= 0) d^3 K <= 8
    return d <= 2 * beta and d ** 3 * K <= 8

def dist(x):
    return min(x - floor(x), ceil(x) - x)

# C4.75 Resonant K D beta u v (center, vertex = beta*u^2/(3v), radius 2 min(beta, 1/D))
def resonant(K, beta, u, v):
    c = div(-u, 3 * v)
    X = div(beta * u * u, 3 * v)
    return (K <= height(u, v) < 2 * K and v != 0 and F(1, 4) <= c <= 1
            and le_min_beta_invroot(dist(X), beta, K))

# 286 exceptional D beta p := Vertex u v and Resonance beta (min beta (1/D)) u v  (C4.77 / C4.76 defs)
def vertex(u, v):
    c = div(-u, 3 * v)
    return v != 0 and F(1, 4) <= c and c <= 1

def resonance(beta, K, u, v):  # Resonance beta delta u v, delta = min(beta, 1/D): |argument - z| <= 2 delta
    arg = div(beta * u * u, 3 * v)
    return le_min_beta_invroot(dist(arg), beta, K)

def exceptional(K, beta, u, v):
    return vertex(u, v) and resonance(beta, K, u, v)

# mode_off premise, written from the record's derivative at the vertex: -beta u^2/(3v) (sign flipped on purpose)
def mode_off_premise(K, beta, u, v):
    if v == 0:
        return True  # not Vertex
    c = F(-u, 3 * v)
    speed = beta * (2 * u * c + 3 * v * c * c)  # = -beta u^2/(3v)
    vert = F(1, 4) <= c <= 1
    res = le_min_beta_invroot(dist(speed), beta, K)
    return not (vert and res)

betas = [F(1, 64), F(1, 16), F(1, 7), F(1, 4), F(1, 3), F(1, 2), F(2, 3), F(3, 4), F(1)]
cubes = {k ** 3: k for k in range(1, 5)}
tot = {"pairs": 0, "v0": 0, "endpoints": 0, "exc": 0, "boundary_eq": 0, "beta_eq_invroot": 0,
       "nonexc_vertex": 0, "uncovered": 0, "miscounted": 0}
for K in range(1, KMAX + 1):
    B = band(K)
    H = {(u, v) for u in range(-2 * K, 2 * K + 1) for v in range(-2 * K, 2 * K + 1) if K <= height(u, v) < 2 * K}
    assert B == H and len(B) == 12 * K * K - 4 * K, K
    assert box(K) == {(u, v) for u in range(-K, K + 1) for v in range(-K, K + 1) if height(u, v) < K}
    for L in range(0, 2 * K + 3):
        C = {p for p in B if height(*p) <= L}
        exp = 0 if L < K else (2 * min(2 * K - 1, L) + 1) ** 2 - (2 * K - 1) ** 2
        assert len(C) == exp, (K, L)
        if L >= 2 * K - 1:
            assert C == B
    bl = list(betas)
    if K in cubes:
        bl.append(F(1, cubes[K]))  # beta = K^(-1/3) exactly
    for beta in bl:
        if K in cubes and beta == F(1, cubes[K]):
            tot["beta_eq_invroot"] += 1
        for (u, v) in B:
            tot["pairs"] += 1
            r = resonant(K, beta, u, v)
            e = exceptional(K, beta, u, v)
            mo = mode_off_premise(K, beta, u, v)
            if v == 0:
                tot["v0"] += 1
                assert not r and not e and mo
            if v != 0 and F(-u, 3 * v) in (F(1, 4), F(1)):
                tot["endpoints"] += 1
            if r != e:
                tot["miscounted"] += 1
            if (not e) and (not mo):
                tot["uncovered"] += 1
            if e and mo:
                tot["miscounted"] += 1
            tot["exc"] += e
            if e:
                d = dist(div(beta * u * u, 3 * v))
                if d == 2 * beta or d ** 3 * K == 8:
                    tot["boundary_eq"] += 1
            if vertex(u, v) and not e:
                tot["nonexc_vertex"] += 1
print("KMAX", KMAX, tot)

# The contributed control's 25 combinations, recounted with my predicates
st = {"pairs": 0, "v0": 0, "endpoints": 0, "boundary": 0, "hit": 0, "nonres_vertex": 0, "eq": 0}
for K in (1, 2, 4, 8, 27):
    B = band(K)
    for beta in [F(1, 16), F(1, 3), F(1, 2), F(3, 4), F(1)]:
        st["eq"] += K * beta ** 3 == 1
        for (u, v) in B:
            st["pairs"] += 1
            if v == 0:
                st["v0"] += 1
                continue
            st["endpoints"] += F(-u, 3 * v) in (F(1, 4), F(1))
            e = exceptional(K, beta, u, v)
            st["hit"] += e
            st["nonres_vertex"] += vertex(u, v) and not e
            if e:
                d = dist(F(beta * u * u, 3 * v))
                st["boundary"] += (d == 2 * beta or K * d ** 3 == 8)
print("control-25", st)
