"""Referee B, PR 88: floating-point sanity re-derivation of §2 (directions and caps) from my own formulas.
Not a proof: a check that the ledger's shape (origin 11666, C 886, rounds, ten directions, caps) is reproduced."""
import math
M = 10**9; a = 0.5 - 1 / M
w, h = 0.07, 0.029999
T0 = M / 20 - 3
def xs(n, w=w, h=h):
    if n == 0: return w
    return abs(math.sin(math.pi * w * n) * math.sin(math.pi * h * n) / (math.pi**2 * h * n * n))
def sinc(y): return 1.0 if y == 0 else math.sin(math.pi * y) / (math.pi * y)
def Y(l): return 2 * a / 3 if l == 0 else (1 - sinc(2 * a * l)) / (math.pi**2 * a * l * l)
NN = 100000
u = 2 * sum(xs(n) for n in range(1, NN)); D1 = 2 * sum(math.sqrt(n) * xs(n) for n in range(1, NN))
Y0 = Y(0); v = 1 - Y0; K = 2 * sum(math.sqrt(l) * Y(l) for l in range(1, NN))
print("check sum Y_l =", Y0 + 2 * sum(Y(l) for l in range(1, NN)))
# check the shift identity numerically for a few alpha, l (H = |B^|, B tent half-width a centred 1/2)
def H(t): return a * sinc(a * t)**2
for alpha in (0.0, 0.123, 0.5, 0.77):
    for l in (0, 1, 2, 5):
        s = sum(H(alpha + q) * H(l - alpha - q) for q in range(-3000, 3000))
        print("shift identity alpha=%.3f l=%d sum=%.9f Y_l=%.9f" % (alpha, l, s, Y(l)))
origin = w * (2 * a * a - Y0)
C = (K * w + Y0 * D1) / math.sqrt(M) + math.sqrt(M) * (w + u) / T0
print("u=%.6f D1=%.6f v=%.6f K=%.6f origin=%.1f ppm C=%.1f ppm" % (u, D1, v, K, origin * 1e6, C * 1e6))
W5 = 6777e-6  # the contribution's (5), not recomputed here
TK = {}
def terms(L, N):
    if (L, N) not in TK: TK[(L, N)] = [xs(k * N) * Y(k * L) for k in range(0, 400)]
    return TK[(L, N)]
def rhs(L, N, r):
    t = terms(L, N)
    return (2 / math.sqrt(r)) * sum(math.sqrt(math.gcd(k, r)) * t[k] for k in range(1, 400))
W = W5; prev = None
for rnd in range(1, 6):
    mu = origin - C - W
    dirs = {}
    for L in range(1, 33):
        for N in range(1, 33):
            if math.gcd(L, N) != 1: continue
            # largest r with rhs >= mu (scan r down from a cap given by gcd(k,r) <= k)
            cap = 0
            t = terms(L, N); bound = (2 * sum(math.sqrt(k) * t[k] for k in range(1, 400)) / mu) ** 2
            for r in range(1, int(bound) + 2):
                if rhs(L, N, r) >= mu: cap = r
            if cap: dirs[(L, N)] = cap
    D2 = max(r * max(L, N) for (L, N), r in dirs.items())
    W6 = math.sqrt(D2) * (K * u + D1 * v) / math.sqrt(M)
    print("round", rnd, "mu=%.0f ppm" % (mu * 1e6), "dirs", len(dirs), "D2", D2, sorted(dirs.items()), "W6=%.0f" % (W6 * 1e6))
    W = min(W5, W6)
    if dirs == prev: break
    prev = dirs
