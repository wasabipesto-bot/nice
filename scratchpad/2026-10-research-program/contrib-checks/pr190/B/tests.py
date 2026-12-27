# Referee B, PR 190: tests of point (i), written from the mathematics (not from check.py).
# Each block checks the true claim on every instance and counts how many instances a mutant
# (a deliberately wrong variant) fails on: a mutant that never fails means the test is too weak.
import sys
from collections import Counter
from fractions import Fraction as F
from math import gcd
from random import Random

rng = Random(1902)
C = Counter()
fail = Counter()

def need(name, cond):
    if not cond:
        fail[name] += 1
        if fail[name] <= 3:
            print("FAIL", name, file=sys.stderr)

# ---------------------------------------------------------------- A: determinant / collinear step
def grid_case(b, M, K, A, S, emap):
    Q = b**3 // M
    R = {z: A * z - Q * emap[z] for z in S}
    for z in S:
        assert M * abs(R[z]) <= b * K and M * z <= b * b
    xs = [z for z in S if z > 0 and R[z] != 0]
    if not xs:
        C["A all-zero control"] += 1
        return
    x = rng.choice(xs)
    D = lambda i, j: i * emap[j] - j * emap[i]
    Ss = S if len(S) <= 150 else rng.sample(S, 150) + [x]
    C["A sets larger than 150 (det bound sampled)"] += len(S) > 150
    worst = max(M * abs(D(i, j)) for i in Ss for j in Ss)
    need("A det bound M|D|<=2K", worst <= 2 * K)
    if worst > K: C["A mutant M|D|<=K fails"] += 1
    ys = [z for z in S if D(x, z) != 0]
    C["A M not dividing b^2"] += (b * b) % M != 0
    C["A closed endpoint attained"] += any(M * abs(R[z]) == b * K for z in S)
    if ys:
        y = ys[0]
        C["A independent"] += 1
        need("A M<=2K", M <= 2 * K)
        img = {(D(x, z), D(y, z)) for z in S}
        need("A injective", len(img) == len(S))
        need("A n<=(4K+1)^2", len(S) <= (4 * K + 1)**2)
        if len(S) > (2 * K + 1)**2: C["A mutant n<=(2K+1)^2 fails"] += 1
    else:
        C["A collinear"] += 1
        for z in S:
            need("A line x R_z = z R_x", x * R[z] == z * R[x])
        u, v = abs(R[x]) // gcd(abs(R[x]), x), x // gcd(abs(R[x]), x)
        C["A collinear v>1"] += v > 1
        V = M * v
        W = min(b * b // V, b * K // M)
        for z in S:
            need("A v | z", z % v == 0)
            need("A w <= |R_z|", z // v <= abs(R[z]))
            need("A w <= W", z // v <= W)
        need("A V>=M, VW<=b^2, MW<=bK", V >= M and V * W <= b * b and M * W <= b * K)
        if any(z % x for z in S): C["A mutant v=x (unreduced) fails"] += 1
        if any((z // v) * V > b * K for z in S): C["A mutant w*V<=bK fails"] += 1

def block_A():
    for b in range(2, 31):
        Mlist = [M for M in range(1, b * b + 1) if b**3 % M == 0]
        for M in Mlist:
            Q = b**3 // M
            for K in (1, 2, 3, 5):
                if b * b < 2 * K + 1: continue
                As = {0, 1, 3, Q // 2 + 1, Q // 3 - 1, Q // 7 + 2, rng.randrange(Q), rng.randrange(Q)}
                for A in As:
                    # every z with an admissible e; e chosen as an admissible integer (two choices if both fit)
                    S0, em, em2 = [], {}, {}
                    for z in range(0, b * b // M + 1):
                        cands = [e for e in range((A * z) // Q - 1, (A * z) // Q + 3)
                                 if M * abs(A * z - Q * e) <= b * K]
                        if cands:
                            S0.append(z); em[z] = cands[0]; em2[z] = cands[-1]
                    if not S0: continue
                    for S in (S0, S0[::2], S0[:5], rng.sample(S0, min(len(S0), 7))):
                        grid_case(b, M, K, A, S, em)
                        grid_case(b, M, K, A, S, em2)

# ---------------------------------------------------------------- B: rank selection (packWidth)
def select(ws, W, p, nspans=9, step=6, start_min=True):
    n = len(ws)
    ks = range(nspans)
    if start_min:
        k = min(ks, key=lambda i: ws[(i + 1) * step * p] - ws[i * step * p])
    else:
        k = 0
    r = k * step * p
    def tri(a):
        j = min(range(p), key=lambda j: ws[a + 2 * j + 2] - ws[a + 2 * j])
        return a + 2 * j
    i = tri(r); j = tri(r + 4 * p)
    return r, i, j

def pack_case(ws, W):
    n = len(ws); p = (n - 1) // 54
    need("B 54p<n<=108p", 54 * p < n <= 108 * p and p >= 1)
    r, i, j = select(ws, W, p)
    pts = [ws[i], ws[i + 1], ws[i + 2], ws[r + 2 * p], ws[r + 3 * p], ws[r + 4 * p], ws[j], ws[j + 1], ws[j + 2]]
    a, bb, c, u, v, w, d, e, f = pts
    need("B order", a < bb < c <= u and u + p <= v and v + p <= w and w <= d < e < f)
    need("B 9(f-a) <= W", 9 * (f - a) <= W)
    need("B 9p(c-a) <= W", 9 * p * (c - a) <= W)
    need("B 9p(f-d) <= W", 9 * p * (f - d) <= W)
    C["B lists"] += 1
    # mutants
    if 9 * (f - a) <= W:
        r0, i0, j0 = select(ws, W, p, start_min=False)
        if 9 * (ws[j0 + 2] - ws[i0]) > W: C["B mutant first span (no min) fails"] += 1
    if v < u + p + 1 or w < v + p + 1: C["B mutant middle gaps >= p+1 fails"] += 1
    pm = n // 54
    if 54 * pm >= n: C["B mutant p=n//54 leaves no rank 54p"] += 1
    if 18 * p * (c - a) > W or 18 * p * (f - d) > W: C["B mutant 18p*delta<=W fails"] += 1

def block_B():
    for n in range(55, 433):
        for W in (n - 1, 3 * n, 1000 * n):
            pack_case(list(range(n - 1)) + [W], W)                         # all but one clustered at 0
            pack_case(sorted(rng.sample(range(W + 1), n)), W)              # sparse random
            pack_case([(W * i) // (n - 1) for i in range(n)], W) if W >= n - 1 else None  # equally spaced
            # clustered: a few dense clumps placed at random
            cl = set()
            while len(cl) < n:
                c0 = rng.randrange(W + 1)
                for t in range(rng.randrange(1, 30)):
                    if c0 + t <= W: cl.add(c0 + t)
            pack_case(sorted(cl)[:n] if len(cl) >= n else sorted(cl), W)
            # front-loaded: geometric growth so that early spans are large
            g = sorted(set(min(W, int(W * (1 - 0.97**i))) for i in range(4 * n)))
            if len(g) >= n:
                pack_case(g[:n - 1] + [W], W)

# ---------------------------------------------------------------- C: change of variables on real floors
def block_C():
    for b in range(2, 10):
        B = b * b; q0 = b**3
        win = lambda x, y: ((x * B + y)**3 // (b * B * B)) % B
        for y in range(B):
            byv = {}
            for x in range(B, b * B):
                byv.setdefault(win(x, y), []).append(x)
            for xs in byv.values():
                for t in range(len(xs) - 1):
                    x, u = xs[t], xs[t + 1]
                    if rng.random() < 0.5 and t + 2 < len(xs): u = xs[t + 2]
                    d = u - x
                    N = 3 * d * y * y + 3 * B * (u * u - x * x) * y + B * B * (u**3 - x**3)
                    need("C B*N is the cube difference", B * N == (u * B + y)**3 - (x * B + y)**3)
                    j = (2 * N + q0 * B) // (2 * q0 * B)
                    need("C |N - q0 B j| < q0", abs(N - q0 * B * j) < q0)
                    if abs(N - q0 * B * j) > b * b: C["C mutant error b^2 fails"] += 1
                    V = rng.randrange(1, B + 1); w, y0 = divmod(y, V)
                    a = 3 * d * V * V
                    lin = (6 * d * y0 + 3 * B * (u * u - x * x)) * V
                    con = 3 * d * y0 * y0 + 3 * B * (u * u - x * x) * y0 + B * B * (u**3 - x**3)
                    need("C recentred polynomial", a * w * w + lin * w + con == N)
                    if 3 * d * V * w * w + lin * w + con != N: C["C mutant coefficient 3dV fails"] += 1
                    C["C pairs"] += 1

# ---------------------------------------------------------------- D: the handoff on real floors
def block_D():
    for b in range(3, 9):
        B = b * b
        Wt = {(x, y): ((x * B + y)**3 // (b * B * B)) % B for x in range(B, b * B) for y in range(B)}
        for y0 in range(B):
            for y in range(y0 + 1, B):
                groups = {}
                for x in range(B, b * B):
                    groups.setdefault((Wt[x, y0], Wt[x, y]), []).append(x)
                for xs in groups.values():
                    for t in range(len(xs) - 2):
                        x1, x2, x3 = xs[t], xs[t + 1], xs[t + 2]
                        a, c = x2 - x1, x3 - x2; g = gcd(a, c)
                        Delta = a * c * (a + c) // g
                        Kw = 2 * (a + c) // g
                        val = 3 * Delta * (y - y0)
                        E = (2 * val + b**3) // (2 * b**3)
                        err = abs(val - b**3 * E)
                        need("D |3Delta(y-y0) - b^3 E| < b K", err < b * Kw)
                        # exact identity of the weighted sum
                        P = lambda x, yy: F((x * B + yy)**3, b * B**3)
                        s = sum(wt * (P(xx, y) - P(xx, y0)) for wt, xx in ((c // g, x1), (-(a + c) // g, x2), (a // g, x3)))
                        need("D weights give 3Delta(y-y0)/b^3", s == F(val, b**3))
                        sw = sum(wt * (P(xx, y) - P(xx, y0)) for wt, xx in ((a // g, x1), (-(a + c) // g, x2), (c // g, x3)))
                        if abs(sw - round(sw)) >= F(Kw, B): C["D mutant swapped weights fails"] += 1
                        if err >= b * Kw // 4 and err > 0: C["D mutant error bK/4 fails"] += 1
                        C["D triples"] += 1
                        C["D closed-near (err >= b(K-1))"] += err >= b * (Kw - 1)

# ---------------------------------------------------------------- E: scales at artificial large bases
def iroot(N, k):
    lo, hi = 0, 1 << (N.bit_length() // k + 2)
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if mid**k <= N: lo = mid
        else: hi = mid
    return lo

def block_E():
    thr1 = 1000**40 // 121**40 + 1
    for b in (thr1, 10**60, 10**240):
        for M in (1, 2, 3, 8, 1000, 10**6):
            for K in (1, 4, 8, 64):
                if K**6 > b: continue
                m = iroot(b**10 * M**3, 6)
                for m_ in (m, m // 3 + 3):
                    lo, hi = 0, b * b
                    while lo + 1 < hi:
                        mid = (lo + hi) // 2
                        if (m_ * mid)**3 <= 1000**3 * b**7: lo = mid
                        else: hi = mid
                    n = hi
                    if n > b * b: continue
                    for v in (1, 2, b // K, b * b // (n * M) or 1):
                        V = M * v
                        W = min(b * b // V, b * K // M)
                        if W < 1: continue
                        k = 1 + 8000 * b**3 // (n * n * V * V)
                        p = (n - 1) // 54
                        need("E 1<=k<m", 1 <= k < m_)
                        need("E 54p<n<=108p", 54 * p < n <= 108 * p)
                        need("E 8000b^3<kn^2V^2<=8000b^3+n^2V^2", 8000 * b**3 < k * n * n * V * V <= 8000 * b**3 + n * n * V * V)
                        need("E 5184kV^2W^3<=b^2mn^3", 5184 * k * V * V * W**3 <= b * b * m_ * n**3)
                        dmax = 2 * k * b**3 // m_
                        a = 3 * dmax * V * V
                        need("E a p^2 > 2b^3 (d=k)", 3 * k * V * V * p * p > 2 * b**3)
                        delta = W // (9 * p)
                        need("E a delta^3 <= 2 b^3 B", a * delta**3 <= 2 * b**3 * b * b)
                        C["E k=1" if k == 1 else "E k>1"] += 1
                        k0 = k - 1
                        if not 8000 * b**3 < k0 * n * n * V * V: C["E mutant k without +1 fails"] += 1

for blk in (block_A, block_B, block_C, block_D, block_E):
    blk()
    print(blk.__name__, "done", flush=True)
for key in sorted(C): print(f"{key}: {C[key]}")
print("FAILURES:", dict(fail) if fail else "none")
