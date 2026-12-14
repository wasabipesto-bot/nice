"""G5 (round 1 of the second run): G4b aligned parabolas + the SQUARE interval condition, with a breakdown.
Mersenne-prime p = b - 1 only. Root n = H*b^E + rep(E) + t, E = L - 1 - e.
Square strings: s1 (top, xi = alpha^2 mod p^2, xi0 = +1) rises from u = xi1(s1); s0 (xi0 = -1) falls from v = xi1(s0).
Condition SQ: [u, u+g) and (v-g, v] disjoint mod p.
Writes g5_k{k}_e{e}_s{seed}.tsv: D, H, t, sq_ok, and for the best 5 a breakdown line on stdout.
usage: g5_parab.py k e nH seed"""
import sys, os, random, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e, nH, seed = map(int, sys.argv[1:5])
b = 1 << k; L = L_of(b); p = b - 1; p2 = p * p; p3 = p2 * p
lo, hi = root_interval(k)
E = L - 1 - e
Hlo, Hhi = -(-lo // b ** E), (hi - 1) // b ** E
inv2 = pow(2, -1, p)
BE = b ** E
rep = (BE - 1) // p
bE2 = pow(b, E, p2); bE3 = pow(b, E, p3); b2E3 = pow(b, 2 * E, p3)
W = 10 if k > 8 else 4
g = E - W
rng = random.Random(seed)
def h_of1(xi): return (((xi // p) % p) - inv2) % p
def kap1(xi):
    h = h_of1(xi); return (xi // p2 - h * h * inv2) % p
def bad_self(c): return c % p <= 2 * g - 3
def overlap_pm(h0, h2):
    d = (h2 - h0) % p
    if d < g or d > p - g: return True
    s = (-h0 - h2) % p
    return s <= 2 * g - 2
def sq_ok(a, beta):
    u = (a * a % p2) // p
    v = ((a * a * bE2 + 2 * a * beta) % p2) // p
    d = (v - g + 1 - u) % p
    return g + 2 <= d <= p - g - 2
Hs = list(range(Hlo, Hhi + 1))
if len(Hs) > nH: Hs = rng.sample(Hs, nH)
st = dict(sol=0, pre=0, sq=0); res = []
for H in Hs:
    a = H * p + 1
    a2, a3 = a * a % p3, pow(a, 3, p3)
    K2 = kap1(a3); h2 = h_of1(a3)
    if bad_self(-2 * h2): continue
    U = (a3 * bE3 - 3 * a2) % p3
    XiU = U // p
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
        if not (lo <= n < hi): continue
        ok = sq_ok(a, beta)
        st['sq'] += ok
        res.append((D(n, k), H, t, int(ok)))
res.sort(reverse=True)
print(f"k={k} e={e} E={E} g={g} H sampled={len(Hs)} solutions={st['sol']} cube-prefilter={st['pre']} "
      f"square-ok={st['sq']} evaluated={len(res)}")
with open(f'g5_k{k}_e{e}_s{seed}.tsv', 'w') as f:
    for r in res: f.write('\t'.join(map(str, r)) + '\n')
for flag in (1, 0):
    v = [r[0] / b for r in res if r[3] == flag]
    if v:
        print(f"  square-ok={flag}: n={len(v)} mean {statistics.mean(v):.4f} max {max(v):.4f} "
              f"share>=0.75 {sum(x >= 0.75 for x in v) / len(v):.3f}")
w = W
for r in [x for x in res if x[3]][:5]:
    Dv, H, t = r[:3]; n = H * BE + rep + t
    sq = digits(n * n, k)[::-1]; cu = digits(n ** 3, k)[::-1]
    gs = [sq[w:E], sq[E + w:2 * E]]; gc = [cu[w:E], cu[E + w:2 * E], cu[2 * E + w:3 * E]]
    S = set(gs[0]) | set(gs[1]); C = set(gc[0]) | set(gc[1]) | set(gc[2])
    npos_c = sum(map(len, gc)); npos_s = sum(map(len, gs))
    allv = set(sq) | set(cu)
    print(f"  D={Dv} ({Dv/b:.4f}) H={H} t={t}: |S|={len(S)}/{npos_s} |C|={len(C)}/{npos_c} "
          f"|S&C|={len(S & C)} (indep {len(S)*len(C)/b:.0f}) gap-union={len(S|C)/b:.4f} "
          f"windows add {len(allv - (S|C))}; positions sq {len(sq)} cu {len(cu)}")
if res:
    v, H, t = res[0][:3]; n = H * BE + rep + t
    assert in_Ib(n, k) and D_checked(n, k) == v; print('  best verified')
