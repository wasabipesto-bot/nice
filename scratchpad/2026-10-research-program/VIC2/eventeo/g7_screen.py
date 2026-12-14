"""G7 (round 3): aligned parabolas (Mersenne-prime p), NO interval prefilter, every aligned solution screened by the
exact gap-string digits (orbits x -> x*b mod p^2 / p^3, digit = b*x // M; no big integers), then the top 5 by
screen score verified by big-integer D. Gives best-of-N with N ~ 10x larger than G5 at equal cost.
usage: g7_screen.py k e nH seed"""
import sys, os, random, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e, nH, seed = map(int, sys.argv[1:5])
b = 1 << k; L = L_of(b); p = b - 1; p2 = p * p; p3 = p2 * p
lo, hi = root_interval(k)
E = L - 1 - e
Hlo, Hhi = -(-lo // b ** E), (hi - 1) // b ** E
inv2 = pow(2, -1, p)
BE = b ** E; rep = (BE - 1) // p
bE2 = pow(b, E, p2); bE3 = pow(b, E, p3); b2E3 = pow(b, 2 * E, p3)
W = 10; g = E - W
rng = random.Random(seed)
def kap1(xi):
    h = (((xi // p) % p) - inv2) % p; return (xi // p2 - h * h * inv2) % p
def orbit(xi, M):
    out = []; x = xi
    for _ in range(g):
        out.append(b * x // M); x = x * b % M
    return out
Hs = list(range(Hlo, Hhi + 1))
if len(Hs) > nH: Hs = rng.sample(Hs, nH)
cand = []
for H in Hs:
    a = H * p + 1
    a2, a3 = a * a % p3, pow(a, 3, p3)
    K2 = kap1(a3)
    U = (a3 * bE3 - 3 * a2) % p3; XiU = U // p
    inv3a2 = pow(3 * a2 % p2, -1, p2)
    c2 = set(orbit(a3, p3)); s1 = set(orbit(a * a % p2, p2))
    for x1 in range(p):
        hp = ((x1 + 2) * inv2) % p
        x2 = (K2 - hp * hp) % p
        t = ((x1 + p * x2 - XiU) * inv3a2) % p2
        beta = p * t - 1
        xi0 = (a3 * b2E3 + 3 * a2 * beta * bE3 + 3 * a * beta * beta) % p3
        if kap1(xi0) != K2: continue
        n = H * BE + rep + t
        if not (lo <= n < hi): continue
        xi1 = (a3 * bE3 + 3 * a2 * beta) % p3
        s0 = orbit((a * a * bE2 + 2 * a * beta) % p2, p2)
        U_ = c2 | s1 | set(s0) | set(orbit(xi1, p3)) | set(orbit(xi0, p3))
        cand.append((len(U_), H, t))
cand.sort(reverse=True)
sc = [c[0] / b for c in cand]
print(f"k={k} e={e} H sampled={len(Hs)} aligned candidates={len(cand)} screen mean {statistics.mean(sc):.4f} "
      f"sd {statistics.pstdev(sc):.4f} max {max(sc):.4f}")
with open(f'g7_k{k}_e{e}_s{seed}.tsv', 'w') as f:
    for c in cand: f.write('\t'.join(map(str, c)) + '\n')
best = None
for s, H, t in cand[:5]:
    n = H * BE + rep + t; v = D(n, k)
    print(f"  screen {s} ({s/b:.4f}) -> D={v} ({v/b:.4f}) H={H} t={t}")
    if best is None or v > best[0]: best = (v, H, t)
v, H, t = best; n = H * BE + rep + t
assert in_Ib(n, k) and D_checked(n, k) == v; print(f'  best D={v} ({v/b:.4f}) verified')
