"""G9 (round 4): carry-aware placement of the aligned parabolas (Mersenne-prime p).
Round-1 diagnosis: cube losses are cross collisions y_A = y_B -+ 1 with OPPOSITE carries; carry ~ [y + z >= p],
z = second base-p digit, so the carry rate of a string is ~ mean(z)/p over the string:
  c2, c0 (xi0 = 1):  z = xi1 + rho          -> P = (xi1 + g/2)/p      (no drift: xi1 + g <= p)
  c1     (xi0 = -2): z = xi1 - 2 rho        -> P = (xi1 - g)/p        (no drift: xi1 >= 2g)
Predicted mismatch M = sum over pairs P_i(1-P_j) + P_j(1-P_i). Keep only aligned solutions that pass the G5 interval
and square conditions, rank by predicted M, screen the lowest-M ones exactly (orbits), verify the top by big ints.
usage: g9_carryaware.py k e nH seed Pmin nscreen"""
import sys, os, random, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e, nH, seed = map(int, sys.argv[1:5]); Pmin = float(sys.argv[5]); nscreen = int(sys.argv[6])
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
def orbit(xi, M):
    out = []; x = xi
    for _ in range(g):
        out.append(b * x // M); x = x * b % M
    return out
Hs = list(range(Hlo, Hhi + 1))
if len(Hs) > nH: Hs = rng.sample(Hs, nH)
cand = []; nsol = 0
x1lo = max(2 * g, g + int(Pmin * p))
for H in Hs:
    a = H * p + 1
    a2, a3 = a * a % p3, pow(a, 3, p3)
    z2 = (a3 // p) % p
    if z2 + g > p: continue
    P2 = (z2 + g / 2) / p
    if P2 < Pmin: continue
    K2 = kap1(a3); h2 = h_of1(a3)
    if bad_self(-2 * h2): continue
    U = (a3 * bE3 - 3 * a2) % p3; XiU = U // p
    inv3a2 = pow(3 * a2 % p2, -1, p2)
    for x1 in range(x1lo, p):
        hp = ((x1 + 2) * inv2) % p
        if bad_self(2 * hp): continue
        x2 = (K2 - hp * hp) % p
        t = ((x1 + p * x2 - XiU) * inv3a2) % p2
        beta = p * t - 1
        xi0 = (a3 * b2E3 + 3 * a2 * beta * bE3 + 3 * a * beta * beta) % p3
        if kap1(xi0) != K2: continue
        nsol += 1
        z0 = (xi0 // p) % p
        if z0 + g > p: continue
        h0 = h_of1(xi0)
        if bad_self(-2 * h0) or overlap_pm(h0, h2): continue
        n = H * BE + rep + t
        if not (lo <= n < hi) or not sq_ok(a, beta): continue
        P = [(z0 + g / 2) / p, (x1 - g) / p, P2]
        M = sum(P[i] * (1 - P[j]) + P[j] * (1 - P[i]) for i in range(3) for j in range(i + 1, 3))
        cand.append((M, H, t, P))
cand.sort()
print(f"k={k} e={e} Pmin={Pmin} H sampled={len(Hs)} aligned in window={nsol} passing all conditions={len(cand)}")
if not cand: sys.exit()
print(f"  predicted M: min {cand[0][0]:.3f} median {cand[len(cand)//2][0]:.3f} max {cand[-1][0]:.3f}")
scr = []
for M, H, t, P in cand[:nscreen]:
    a = H * p + 1; beta = p * t - 1
    xis = [(a ** 3 * b2E3 + 3 * a * a * beta * bE3 + 3 * a * beta * beta) % p3, (a ** 3 * bE3 + 3 * a * a * beta) % p3, a ** 3 % p3]
    cs = [orbit(xi, p3) for xi in xis]
    C = set(cs[0]) | set(cs[1]) | set(cs[2])
    S = set(orbit(a * a % p2, p2)) | set(orbit((a * a * bE2 + 2 * a * beta) % p2, p2))
    lam = 1 - len(C) / (3 * g)
    scr.append((len(S | C), lam, M, H, t, P))
scr.sort(reverse=True)
lams = [s[1] for s in scr]; sc = [s[0] / b for s in scr]
print(f"  screened {len(scr)}: lambda mean {statistics.mean(lams):.4f} min {min(lams):.4f}; screen mean {statistics.mean(sc):.4f} max {max(sc):.4f}")
with open(f'g9_k{k}_e{e}_s{seed}.tsv', 'w') as f:
    for s in scr: f.write('\t'.join(map(str, s[:5])) + '\n')
best = None
for s in scr[:4]:
    n = s[3] * BE + rep + s[4]; v = D(n, k)
    print(f"  screen {s[0]} ({s[0]/b:.4f}) lambda {s[1]:.4f} M {s[2]:.3f} P {[round(x,2) for x in s[5]]} -> D={v} ({v/b:.4f}) H={s[3]} t={s[4]}")
    if best is None or v > best[0]: best = (v, s[3], s[4])
v, H, t = best; n = H * BE + rep + t
assert in_Ib(n, k) and D_checked(n, k) == v; print(f"  best D={v} ({v/b:.4f}) verified")
