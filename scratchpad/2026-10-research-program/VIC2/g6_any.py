"""G6 (round 2): the parab family transplanted to ANY odd p = b - 1 (composite p for k = 9, 10, 11, 12, 14).
n = H*b^E + rep(E) + t, E = L - 1 - e  (alpha = 1, beta = -1 mod p: square strings are intervals for every p).
mode align: t solved so kappa(c1) = kappa(c2), keep kappa(c0) = kappa(c2) (needs gcd(3, p) = 1); same interval
            prefilter as G5 (X <-> -X and I0 vs +-I2), plus the square condition.
mode rand : t uniform mod p^2 (no alignment), square condition only.
Breakdown for the best 3 square-ok members: |S|, |C| (distinct share of cube gap positions), |S&C| vs independent.
usage: g6_any.py k e mode nH seed"""
import sys, os, random, statistics
from math import gcd
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e = int(sys.argv[1]), int(sys.argv[2]); mode = sys.argv[3]; nH, seed = int(sys.argv[4]), int(sys.argv[5])
b = 1 << k; L = L_of(b); p = b - 1; p2 = p * p; p3 = p2 * p
lo, hi = root_interval(k)
E = L - 1 - e
Hlo, Hhi = -(-lo // b ** E), (hi - 1) // b ** E
inv2 = pow(2, -1, p)
BE = b ** E; rep = (BE - 1) // p
bE2 = pow(b, E, p2); bE3 = pow(b, E, p3); b2E3 = pow(b, 2 * E, p3)
W = 10; g = E - W
rng = random.Random(seed)
def h_of1(xi): return (((xi // p) % p) - inv2) % p
def kap1(xi):
    h = h_of1(xi); return (xi // p2 - h * h * inv2) % p
def bad_self(c): return c % p <= 2 * g - 3
def overlap_pm(h0, h2):
    d = (h2 - h0) % p
    if d < g or d > p - g: return True
    return (-h0 - h2) % p <= 2 * g - 2
def sq_ok(a, beta):
    u = (a * a % p2) // p
    v = ((a * a * bE2 + 2 * a * beta) % p2) // p
    d = (v - g + 1 - u) % p
    return g + 2 <= d <= p - g - 2
Hs = list(range(Hlo, Hhi + 1))
if len(Hs) > nH: Hs = rng.sample(Hs, nH)
res = []; st = dict(sol=0, pre=0)
for H in Hs:
    a = H * p + 1
    a2, a3 = a * a % p3, pow(a, 3, p3)
    if mode == 'rand':
        for _ in range(3):
            t = rng.randrange(p2); beta = p * t - 1
            n = H * BE + rep + t
            if lo <= n < hi and sq_ok(a, beta):
                res.append((D(n, k), H, t))
        continue
    assert gcd(3, p) == 1
    K2 = kap1(a3); h2 = h_of1(a3)
    if bad_self(-2 * h2): continue
    U = (a3 * bE3 - 3 * a2) % p3; XiU = U // p
    inv3a2 = pow(3 * a2 % p2, -1, p2)
    for x1 in range(2 * g, p):
        hp = ((x1 + 2) * inv2) % p
        if bad_self(2 * hp): continue
        x2 = (K2 - hp * hp) % p
        t = ((x1 + p * x2 - XiU) * inv3a2) % p2
        beta = p * t - 1
        xi0 = (a3 * b2E3 + 3 * a2 * beta * bE3 + 3 * a * beta * beta) % p3
        if kap1(xi0) != K2: continue
        st['sol'] += 1
        h0 = h_of1(xi0)
        if bad_self(-2 * h0) or overlap_pm(h0, h2): continue
        if (xi0 // p) % p + g > p or (a3 // p) % p + g > p: continue
        st['pre'] += 1
        n = H * BE + rep + t
        if lo <= n < hi and sq_ok(a, beta):
            res.append((D(n, k), H, t))
res.sort(reverse=True)
v = [r[0] / b for r in res]
print(f"k={k} p={p} mode={mode} e={e} E={E} H sampled={len(Hs)} {st} square-ok evaluated={len(res)}"
      + (f" mean {statistics.mean(v):.4f} max {max(v):.4f}" if v else ""))
with open(f'g6_k{k}_{mode}_e{e}_s{seed}.tsv', 'w') as f:
    for r in res: f.write('\t'.join(map(str, r)) + '\n')
for r in res[:3]:
    Dv, H, t = r; n = H * BE + rep + t
    sq = digits(n * n, k)[::-1]; cu = digits(n ** 3, k)[::-1]
    gs = [sq[W:E], sq[E + W:2 * E]]; gc = [cu[W:E], cu[E + W:2 * E], cu[2 * E + W:3 * E]]
    S = set(gs[0]) | set(gs[1]); C = set().union(*map(set, gc)); npc = sum(map(len, gc))
    print(f"  D={Dv} ({Dv/b:.4f}) H={H} t={t}: |S|={len(S)}/{sum(map(len, gs))} |C|={len(C)}/{npc} "
          f"(per string {[len(set(x)) for x in gc]} of {len(gc[0])}) |S&C|={len(S & C)} (indep {len(S)*len(C)/b:.0f})")
if res:
    Dv, H, t = res[0]; n = H * BE + rep + t
    assert in_Ib(n, k) and D_checked(n, k) == Dv; print('  best verified')
