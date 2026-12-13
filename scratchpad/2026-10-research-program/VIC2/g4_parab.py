"""G4 'aligned parabolas' (design round 2), for PRIME p = b - 1 (Mersenne prime), b = 2^k.

Root n = H*b^E + rep(E) + t  (E = L-1, rep(E) = (b^E - 1)/p), i.e. n = (alpha*b^E + beta)/p with
alpha = H*p + 1, beta = p*t - 1. Mod p: alpha = 1, beta = -1.
Exact top-base-p-digit formula of the gap string with fraction xi/p^3 (xi = xi0 + p xi1 + p^2 xi2):
    y(rho) = xi2 + rho*xi1 + C(rho,2)*xi0 + floor((xi1 + rho*xi0)/p)  (mod p);  digit = y or y+1 (rare).
Cube gaps: c2 (top, xi0 = 1), c1 (middle, xi0 = -2), c0 (bottom, xi0 = 1).
 xi0 = 1 : y = (rho+h)^2/2 + kappa,      h = xi1 - 1/2,      kappa = xi2 - h^2/2   (no drift iff xi1 + g <= p)
 xi0 = -2: y = kappa' - (rho-h')^2,      h' = (xi1+2)/2,     kappa' = xi2 + h'^2   (no drift iff xi1 >= 2g)
For p = 7 mod 8 prime, -2 is a non-residue, so {kappa + X^2/2} and {kappa - Y^2} are disjoint when kappa = kappa'.
Design: choose t (mod p^2) so that kappa(c1) = kappa(c2) [p solutions, one per xi1], then keep those with
kappa(c0) = kappa(c2). Survivors are evaluated exactly (big integers).
usage: g4_parab.py k [maxH]"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *

k = int(sys.argv[1])
b = 1 << k; L = L_of(b); p = b - 1; p2 = p * p; p3 = p2 * p
lo, hi = root_interval(k)
E = L - 1
Hlo, Hhi = lo // b ** E, hi // b ** E
inv2 = pow(2, -1, p)
rep = (b ** E - 1) // p
bE3 = pow(b, E, p3); b2E3 = pow(b, 2 * E, p3)
g = E - 8  # conservative usable gap length (windows of a few digits)


def kap1(xi):  # xi0 == 1
    x1 = (xi // p) % p; x2 = xi // p2
    h = (x1 - inv2) % p
    return (x2 - h * h * inv2) % p, x1


def kapm2(xi):  # xi0 == p-2
    x1 = (xi // p) % p; x2 = xi // p2
    hp = ((x1 + 2) * inv2) % p
    return (x2 + hp * hp) % p, x1


results = []
nsol = 0
for H in range(Hlo, Hhi + 1):
    a = H * p + 1
    a2, a3 = a * a % p3, pow(a, 3, p3)
    xi_c2 = a3
    assert xi_c2 % p == 1
    K2, x1c2 = kap1(xi_c2)
    U = (a3 * bE3 - 3 * a2) % p3        # c1 fraction at t = 0 (beta = -1)
    assert U % p == p - 2
    XiU = U // p
    inv3a2 = pow(3 * a2 % p2, -1, p2)
    for x1 in range(2 * g, p):          # c1 without drift
        hp = ((x1 + 2) * inv2) % p
        x2 = (K2 - hp * hp) % p
        Xi = x1 + p * x2
        t = ((Xi - XiU) * inv3a2) % p2
        beta = p * t - 1
        xi_c1 = (a3 * bE3 + 3 * a2 * beta) % p3
        assert kapm2(xi_c1)[0] == K2 and xi_c1 % p == p - 2
        xi_c0 = (a3 * b2E3 + 3 * a2 * beta * bE3 + 3 * a * beta * beta) % p3
        assert xi_c0 % p == 1
        K0, x1c0 = kap1(xi_c0)
        if K0 != K2:
            continue
        nsol += 1
        n = H * b ** E + rep + t
        if not (lo <= n < hi):
            continue
        results.append((D(n, k), H, t, x1, x1c0, x1c2))
results.sort(reverse=True)
print(f"k={k} p={p} L={L} H in [{Hlo},{Hhi}] solutions(kappa0=kappa1=kappa2)={nsol} in I_b={len(results)}")
for r in results[:10]:
    print(f"  D={r[0]} ({r[0]/b:.4f}) H={r[1]} t={r[2]} xi1(c1)={r[3]} xi1(c0)={r[4]} xi1(c2)={r[5]}")
if results:
    v, H, t = results[0][:3]
    n = H * b ** E + rep + t
    assert D_checked(n, k) == v and in_Ib(n, k)
    print("  best verified by divmod")
