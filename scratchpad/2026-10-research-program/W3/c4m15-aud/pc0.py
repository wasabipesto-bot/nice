# Audit test of Lemma PC0 (C4-M15 §1) in exact integer arithmetic.
# f(y) = (A y^2 + Bc y + C) / Q, a = A/Q > 0, delta = Dn/Dd; S = {y in [y0, y0+N) integer : ||f(y)|| < delta}
# (exact: min(r, Q-r) * Dd < Dn * Q with r = (A y^2 + Bc y + C) mod Q). Hypothesis 16 delta sqrt(D) <= 1,
# D = 2 delta / a, checked exactly as 512 delta^3 <= a. Interval of length N holding N integers y0..y0+N-1
# (length N-1 <= N, so the lemma applies with N).
# Bound: 2 + 2^(2/3) N a^(1/3) + 8 N delta + (32 N delta + 1)(4.79 sqrt(D) + 6 delta D + 3.4) (float, ratio printed).
# Families: R random; C collinear (slope u/q plus tiny curvature, delta at the hypothesis edge); E exactly
# 16 delta sqrt(D) = 1; L large N delta; W the shape of Corollary PC (a = 3d/(bB^2), delta = 1/B).
# Also the mutant without the slope term (bound minus the (32N delta + 1)(...) term) and with W0 = (2/a)^(1/3) only.
import random, math, sys

def count(A, Bc, C, Q, Dn, Dd, y0, N):
    c = 0
    for y in range(y0, y0 + N):
        r = (A * y * y + Bc * y + C) % Q
        if min(r, Q - r) * Dd < Dn * Q:
            c += 1
    return c

def bound(A, Q, Dn, Dd, N):
    a = A / Q; d = Dn / Dd; D = 2 * d / a
    full = 2 + 2 ** (2 / 3) * N * a ** (1 / 3) + 8 * N * d + (32 * N * d + 1) * (4.79 * math.sqrt(D) + 6 * d * D + 3.4)
    mut = 2 + 2 ** (2 / 3) * N * a ** (1 / 3) + 8 * N * d
    return full, mut

def hyp(A, Q, Dn, Dd):
    return 512 * Dn ** 3 * Q <= A * Dd ** 3

def main():
    seed = int(sys.argv[1]); trials = int(sys.argv[2]); rnd = random.Random(seed)
    stats = {}
    def rec(fam, A, Bc, C, Q, Dn, Dd, y0, N):
        if A <= 0 or not hyp(A, Q, Dn, Dd):
            return
        c = count(A, Bc, C, Q, Dn, Dd, y0, N)
        full, mut = bound(A, Q, Dn, Dd, N)
        st = stats.setdefault(fam, [0, 0, 0.0, None, 0, 0.0])
        st[0] += 1
        if c > full: st[1] += 1
        if c / full > st[2]: st[2] = c / full; st[3] = (A, Bc, C, Q, Dn, Dd, y0, N, c, round(full, 2))
        if c > mut: st[4] += 1
        if c / max(mut, 1e-9) > st[5]: st[5] = c / mut
    for _ in range(trials):
        # R: random
        Q = rnd.randint(10 ** 3, 10 ** 12); A = rnd.randint(1, Q); a = A / Q
        dmax = (a / 512) ** (1 / 3); Dd = 10 ** 6; Dn = max(1, int(dmax * Dd * rnd.random()))
        N = rnd.randint(1, 3000)
        rec('R', A, rnd.randrange(Q), rnd.randrange(Q), Q, Dn, Dd, rnd.randint(-5000, 5000), N)
        # C: collinear: f = A y^2/Q + (u/q) y + gamma; Q multiple of q
        q = rnd.randint(1, 40); u = rnd.randint(0, q); Q = q * rnd.randint(10 ** 6, 10 ** 9)
        A = rnd.randint(1, max(1, Q // 10 ** rnd.randint(4, 9)))
        a = A / Q; Dd = 10 ** 9; Dn = max(1, int((a / 512) ** (1 / 3) * Dd * 0.999))
        N = rnd.randint(50, 3000)
        rec('C', A, u * (Q // q) + rnd.randint(-3, 3), rnd.randrange(Q), Q, Dn, Dd, -rnd.randint(0, N), N)
        # E: exactly 512 delta^3 = a: delta = 1/k, a = 512/k^3
        k = rnd.randint(9, 400); Q = k ** 3 * rnd.randint(1, 50); A = 512 * (Q // k ** 3)
        N = rnd.randint(1, 3000)
        rec('E', A, rnd.randrange(Q), rnd.randrange(Q), Q, 1, k, rnd.randint(-5000, 5000), N)
        # L: large N delta: a not tiny
        Q = 10 ** 6; A = rnd.randint(10 ** 4, 10 ** 6); a = A / Q; Dd = 10 ** 6
        Dn = max(1, int((a / 512) ** (1 / 3) * Dd * (0.5 + 0.5 * rnd.random())))
        rec('L', A, rnd.randrange(Q), rnd.randrange(Q), Q, Dn, Dd, 0, rnd.randint(2000, 6000))
        # W: Corollary PC shape: f = (3d/(b B^2)) y^2 + beta y + gamma, delta = 1/B, N = B
        b = rnd.choice([2, 3, 5, 7, 10, 11, 13]); s = rnd.randint(1, 4); B = b ** s
        if B > 3000: continue
        dmin = -(-171 * b // B); d = rnd.randint(max(1, dmin), max(1, dmin) * 50)
        Q = b * B * B * rnd.randint(1, 1000); A = 3 * d * (Q // (b * B * B))
        rec('W', A, rnd.randrange(Q), rnd.randrange(Q), Q, 1, B, 0, B)
    for fam in sorted(stats):
        st = stats[fam]
        print(f"family {fam}: cases {st[0]} failures {st[1]} worst ratio {st[2]:.4f} at {st[3]} | mutant (no slope term) failures {st[4]} worst {st[5]:.3f}")

main()
