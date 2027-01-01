# Referee A, pull request 316: own recount of the exact counts the notes report for their 56 generic cases
# (parameters as listed in the notes' control program: (N, xi) in five pairs, R in {1,3,5,8}, H in {1,2,5}, 4H <= N).
# Exact rationals only. Counts: floor changes per coordinate over shifts s = h/N, h = 0..H-1, at every sample point;
# sample points with an integer coordinate of R*P(t); cases whose closed strips (width 4*eps, eps = R*H/N) miss a point.
from fractions import Fraction as Q
from math import ceil, floor

pairs = [(Q(8), Q(0)), (Q(32), Q(-1)), (Q(385, 3), Q(-1, 7)), (Q(256), Q(0)), (Q(512), Q(1, 2))]
cases = 0; ch = [0, 0]; hits = 0; partial = 0; viol = 0
for N, xi in pairs:
    assert N <= 1000
    ts = [(j + xi) / N for j in range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))]
    assert all(Q(1, 2) <= t < Q(3, 4) for t in ts)
    for R in (1, 3, 5, 8):
        for H in (1, 2, 5):
            if 4 * H > N: continue
            cases += 1
            eps = Q(R * H) / N
            P = lambda t: (R * t * t, R * t ** 3)
            def risk(t):
                return any(min(v - floor(v), 1 - (v - floor(v))) <= 4 * eps for v in P(t))
            if not all(risk(t) for t in ts): partial += 1
            hits += sum(1 for t in ts if any(v == floor(v) for v in P(t)))
            for h in range(H):
                s = Q(h) / N
                for t in ts:
                    a, b = P(t); c, d = P(t + s)
                    if floor(a) != floor(c): ch[0] += 1
                    if floor(b) != floor(d): ch[1] += 1
                    # exact structural facts: displacement <= 4 eps, Taylor remainder <= 5 R s^2, floors kept off strips
                    lin = (a + R * s * 2 * t, b + R * s * 3 * t * t)
                    if not (abs(c - a) <= 4 * eps and abs(d - b) <= 4 * eps): viol += 1
                    if not (abs(c - lin[0]) + abs(d - lin[1]) <= 5 * R * s * s): viol += 1
                    if not (risk(t) or (floor(a), floor(b)) == (floor(c), floor(d))): viol += 1
print("cases", cases, "floor changes per coordinate", ch, "exact integer hits", hits,
      "cases with strips missing a point", partial, "violations of the exact facts", viol)
