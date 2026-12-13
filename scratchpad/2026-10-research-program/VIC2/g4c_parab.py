"""G4c (records xi1 of c0, c1, c2 for every survivor; dump to file):
G4b: aligned parabolas with a longer head (E = L - 1 - e, head H has e+1 digits) to get many solutions,
prefiltered by the interval conditions (each cube string injective on its X-interval; I0, I2 disjoint up to sign),
then exact D. Prime p only (k = 13, 17, 19). Single block d = 1.
usage: g4b_parab.py k e nH seed"""
import sys, os, random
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
bE3 = pow(b, E, p3); b2E3 = pow(b, 2 * E, p3)
g = E - 10
rng = random.Random(seed)
def h_of1(xi): return (((xi // p) % p) - inv2) % p          # X = rho + h
def h_ofm2(xi): return ((((xi // p) % p) + 2) * inv2) % p   # X = rho - h'
def kap1(xi):
    h = h_of1(xi); return (xi // p2 - h * h * inv2) % p
def bad_self(c):  # rho + rho' = c (mod p) has a solution with rho != rho' in [0, g)
    return c % p <= 2 * g - 3
def overlap_pm(h0, h2):  # I0 = h0 + [0,g), I2 = h2 + [0,g): I0 cap I2 or I0 cap -I2 nonempty
    d = (h2 - h0) % p
    if d < g or d > p - g: return True
    s = (-h0 - h2) % p  # rho0 + rho2 = s
    return s <= 2 * g - 2
Hs = list(range(Hlo, Hhi + 1))
if len(Hs) > nH: Hs = rng.sample(Hs, nH)
stats = dict(sol=0, pre=0); res = []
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
        stats['sol'] += 1
        h0 = h_of1(xi0)
        if bad_self(-2 * h0) or overlap_pm(h0, h2): continue
        # no drift: xi1 + g <= p for xi0=1 strings
        if (xi0 // p) % p + g > p or (a3 // p) % p + g > p: continue
        stats['pre'] += 1
        n = H * BE + rep + t
        if lo <= n < hi:
            res.append((D(n, k), H, t, (xi0 // p) % p, (U // p + 3 * a2 * t) % p if False else x1, (a3 // p) % p))
res.sort(reverse=True)
print(f"k={k} e={e} H sampled={len(Hs)} solutions={stats['sol']} pass-interval={stats['pre']} evaluated={len(res)}")
for r in res[:5]: print(f"  D={r[0]} ({r[0]/b:.4f}) H={r[1]} t={r[2]} xi1(c0,c1,c2)={r[3:]}")
with open(f'g4c_k{k}_e{e}_s{seed}.tsv','w') as f:
    for r in res: f.write('\t'.join(map(str, r)) + '\n')
if res:
    import statistics
    print(f"  mean over survivors {statistics.mean(r[0] for r in res)/b:.4f}")
    v, H, t = res[0][:3]; n = H * BE + rep + t
    assert in_Ib(n, k) and D_checked(n, k) == v; print('  best verified')
