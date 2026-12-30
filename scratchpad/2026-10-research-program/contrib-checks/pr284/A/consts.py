# Referee A, pull request 284: exact re-derivation of the constants and of the finite geometry.
# Standard library only; exact rationals everywhere except where stated.
from fractions import Fraction as Q

MAX_K, MS = 60, list(range(1, 41)) + [64, 100, 257]   # size limit: nothing larger is ever enumerated
assert MAX_K <= 60 and max(MS) <= 257
out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

# 1. Constant chain.
# grid_sum: |sum| <= 13 N / sqrt(R B); normalize: |mean| <= 2*(13N/sqrt(RB))/(N w) = 26/(w sqrt(RB))
# squared: 26^2/(w^2 R B)
c_sq = 26**2
say("26^2 =", c_sq, "(676)")
say("exterior B=K/4: 676*4 =", c_sq*4, "(2704), times sum P_i = 1")
say("ranked B=K(n+1)w, P<=12w: 12*676 =", 12*c_sq, "(8112) per 1/(n+1)")
say("two sides: 2*8112 =", 2*12*c_sq, "= 96*13^2 =", 96*13**2, "(16224)")
say("near: 3 intervals * 12w = 36w")
# weight bound: count_i < Nw+1, total > N/4-1 >= N/8 (N >= 8): need Nw+1 <= 12w*N/8 = 3Nw/2 <=> Nw >= 2
for Nw in [Q(2), Q(9, 4), Q(3), Q(10)]:
    say("Nw =", Nw, ": (Nw+1)/(1.5 Nw) =", (Nw+1)/(Q(3, 2)*Nw), "<= 1 :", (Nw+1) <= Q(3, 2)*Nw)

# 2. Curvature bounds on I over the shell, exact, every integer (u,v) with K <= max(|u|,|v|) < 2K.
# bend(t) = 2u + 6vt is affine in t, so inf/sup over [1/2,3/4] is attained at the endpoints unless it vanishes inside.
def shell(K):
    for u in range(-2*K+1, 2*K):
        for v in range(-2*K+1, 2*K):
            if K <= max(abs(u), abs(v)) < 2*K:
                yield u, v

worst_ext = None  # min over exterior modes of min_{t in [1/2,3/4]} |bend| / K
worst_up = None   # max over all modes of sup_{t in [1/2,3/4]} |bend| / K
worst_v = None    # min over vertex modes of 3|v|/K (must be >= 1)
for K in range(1, MAX_K + 1):
    for u, v in shell(K):
        a, b = 2*u + 6*v*Q(1, 2), 2*u + 6*v*Q(3, 4)
        up = max(abs(a), abs(b)) / K
        if worst_up is None or up > worst_up[0]:
            worst_up = (up, K, u, v)
        vertex = v != 0 and Q(1, 4) <= Q(-u, 3*v) <= 1
        if vertex:
            r = Q(3*abs(v), K)
            if worst_v is None or r < worst_v[0]:
                worst_v = (r, K, u, v)
        else:
            if (a > 0) != (b > 0) or a == 0 or b == 0:
                say("ERROR exterior bend vanishes on I", K, u, v)
            lo = min(abs(a), abs(b)) / K
            if worst_ext is None or lo < worst_ext[0]:
                worst_ext = (lo, K, u, v)
        if isinstance(worst_up, Q):
            pass
    # keep tuple form for up
say("K=1..60: min over exterior modes of min_I |2u+6vt|/K =", worst_ext, "(Lean uses 1/4)")
say("K=1..60: max over all modes of sup_I |2u+6vt|/K =", worst_up, "(Lean uses 16; strict < 13 in theory)")
say("K=1..60: min over vertex modes of 3|v|/K =", worst_v, "(must be >= 1)")

# 3. The far/near split, the ranks and the harmonic sum, exact, for many rational vertices c in [1/4,1].
def split(m, c):
    w = Q(1, 4*m)
    x = [Q(1, 2) + i*w for i in range(m)]
    L = [i for i in range(m) if x[i] + 2*w <= c]
    Rr = [i for i in range(m) if c + w <= x[i]]
    M = [i for i in range(m) if x[i] - w < c < x[i] + 2*w]
    return w, x, L, Rr, M

maxmid = 0
attained3 = None
checked = 0
worst_ratio = Q(0)
for m in MS:
    w = Q(1, 4*m)
    cs = set()
    for k in range(0, 12*m + 1):            # every multiple of w/4 in [1/4, 1]: cuts, ends, quarter points
        cs.add(Q(1, 4) + k*w/4)
    cs |= {Q(1, 4), Q(1), Q(1, 2), Q(3, 4), Q(1, 2) + w/3, Q(3, 4) - w/7}
    for c in sorted(cs):
        if not (Q(1, 4) <= c <= 1):
            continue
        w, x, L, Rr, M = split(m, c)
        checked += 1
        # partition of range(m) into L, Rr, M, disjoint
        assert sorted(L + Rr + M) == list(range(m)) and len(set(L + Rr + M)) == m, (m, c)
        # far = infimum distance >= w ; near = < w
        for i in range(m):
            d = max(c - (x[i] + w), x[i] - c, Q(0))
            assert (i in L or i in Rr) == (d >= w), (m, c, i)
        maxmid = max(maxmid, len(M))
        if len(M) == 3 and attained3 is None:
            attained3 = (m, c, M)
        # ranks: left n = r - i (r = max L), right n = i - l (l = min Rr); (n+1)w <= distance
        hs = Q(0)
        for side, rank in ((L, (lambda i: max(L) - i)), (Rr, (lambda i: i - min(Rr)))):
            ranks = [rank(i) for i in side]
            assert len(set(ranks)) == len(ranks) and all(0 <= n < m for n in ranks)
            for i in side:
                d = max(c - (x[i] + w), x[i] - c)
                assert (rank(i) + 1) * w <= d, (m, c, i)
            s = sum(w / max(c - (x[i] + w), x[i] - c) for i in side)
            hs += s
        H = sum(Q(1, n) for n in range(1, m + 1))
        if H and hs / H > worst_ratio:
            worst_ratio = hs / H
say("split checked at", checked, "vertices; largest number of near intervals:", maxmid, "attained e.g.", attained3)
say("largest (sum over both sides of w/dist) / H_m:", worst_ratio, "(<= 2 required: one H_m per side)")

# 4. Vertex on a cut, at an end, m = 1.
for m, c in ((8, Q(1, 2) + 3*Q(1, 32)), (8, Q(1, 2)), (8, Q(3, 4)), (1, Q(1, 4)), (1, Q(1)), (1, Q(5, 8))):
    w, x, L, Rr, M = split(m, c)
    say("m =", m, "c =", c, ": left", L, "right", Rr, "near", M)

open_path = __file__.rsplit("/", 1)[0] + "/consts.out"
with open(open_path, "w") as f:
    f.write("\n".join(out) + "\n")
print("\n".join(out))
