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


from math import gcd
def steps(A, Bc, C, Q, Dn, Dd, y0, N):
    # intermediate claims of the proof: (1) the M_i interval, (2) #non-flat, (4) block length, (5) #slopes, (6) P(q)
    a = A / Q; d = Dn / Dd; D = 2 * d / a
    ys = []; ns = {}
    for y in range(y0, y0 + N):
        v = A * y * y + Bc * y + C; r = v % Q
        if min(r, Q - r) * Dd < Dn * Q:
            ys.append(y); ns[y] = (v - r) // Q if r <= Q - r else (v + Q - r) // Q
    bad = []
    n = len(ys)
    flat = []
    for i in range(n - 2):
        y1, y2, y3 = ys[i], ys[i + 1], ys[i + 2]; g, g2 = y2 - y1, y3 - y2; H = g + g2
        M = g2 * ns[y1] - H * ns[y2] + g * ns[y3]
        if not (abs(A * g * g2 * H - Q * M) * Dd < 2 * H * Dn * Q): bad.append('M')
        flat.append(M == 0)
    W0 = min((2 / a) ** (1 / 3), 1 / (4 * d))
    nonflat = sum(1 for f in flat if not f)
    if n >= 3 and not (nonflat < 2 * N / W0 + 1e-9): bad.append('nonflat')
    blocks = []; i = 0
    while i < len(flat):
        if flat[i]:
            j = i
            while j + 1 < len(flat) and flat[j + 1]: j += 1
            blocks.append(ys[i:j + 3]); i = j + 1
        else: i += 1
    slopes = {}
    for bl in blocks:
        dy = bl[1] - bl[0]; dn = ns[bl[1]] - ns[bl[0]]; g0 = gcd(dn, dy); u, q = dn // g0, dy // g0
        if not (len(bl) <= 2 + 2 * math.sqrt(D) / q + 1e-9): bad.append('blocklen')
        slopes.setdefault((u, q), set()).update(bl)
    if not (len(slopes) <= 32 * N * d + 1 + 1e-9): bad.append('slopes')
    for (u, q), pts in slopes.items():
        if not (len(pts) <= 4.79 * math.sqrt(D) / q + 6 * d * D / q + 3.4 + 1e-9): bad.append('Pq')
    nb = sum(len(b) - 2 for b in blocks)
    if n >= 3 and n - 2 != nonflat + nb: bad.append('identity')
    return bad, len(blocks), max([len(b) for b in blocks] + [0]), len(slopes)

def main():
    seed = int(sys.argv[1]); trials = int(sys.argv[2]); rnd = random.Random(seed)
    stats = {}
    def rec(fam, A, Bc, C, Q, Dn, Dd, y0, N):
        if A <= 0 or not hyp(A, Q, Dn, Dd):
            return
        c = count(A, Bc, C, Q, Dn, Dd, y0, N)
        bad, nbl, mxl, nsl = steps(A, Bc, C, Q, Dn, Dd, y0, N)
        sb = stats.setdefault(fam + '-steps', [0, 0, 0.0, None, 0, 0.0, 0, 0, 0])
        sb[0] += 1; sb[1] += (1 if bad else 0); sb[6] = max(sb[6], nbl); sb[7] = max(sb[7], mxl); sb[8] = max(sb[8], nsl)
        if bad and sb[3] is None: sb[3] = (bad[:3], A, Bc, C, Q, Dn, Dd, y0, N)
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
        if fam.endswith('-steps'):
            print(f"family {fam}: cases {st[0]} with a failed intermediate claim {st[1]} first {st[3]} | max blocks {st[6]} max block length {st[7]} max slopes {st[8]}"); continue
        print(f"family {fam}: cases {st[0]} failures {st[1]} worst ratio {st[2]:.4f} at {st[3]} | mutant (no slope term) failures {st[4]} worst {st[5]:.3f}")

main()
