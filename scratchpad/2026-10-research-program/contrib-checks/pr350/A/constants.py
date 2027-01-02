"""Referee A, PR 350: exact arithmetic for the constants, substitutions and thresholds."""
from fractions import Fraction as Fr
from math import isqrt


def loss(D, rho):
    return 2 * rho + Fr(1, D) + Fr(8) / (D * rho)


out = []
# loss_scale and the substitution D = T^2, rho = eta = 1/T, P = 32 T^4
for T in list(range(1, 2001)):
    L = loss(T * T, Fr(1, T))
    assert L == Fr(10, T) + Fr(1, T * T)
    assert L <= Fr(11, T)
    assert L + Fr(1, T) <= Fr(12, T)
    assert (L + Fr(1, T) == Fr(12, T)) == (T == 1)
    D, P, eta = T * T, 32 * T ** 4, Fr(1, T)
    assert 32 * D <= P
    # P^2 #E eta^2 <= 256 D^2 B  <=>  4 T^2 #E <= B : the factor is an identity
    assert Fr(P * P) * eta * eta == 256 * D * D * 4 * T * T
out.append("T=1..2000: loss(T^2,1/T) = 10/T + 1/T^2 <= 11/T; +eta gives <= 12/T, equality only at T=1; "
           "P^2 eta^2 = 256 D^2 * 4T^2 exactly (so #E <= B/(4T^2))")
out.append("coordinator's rho=2/T instead: loss(T^2,2/T) = " + str(loss(4, Fr(2, 2))) +
           " at T=2; in general 8/T + 1/T^2 (also <= 12/T - 1/T); the source has rho = 1/T")

# least T with 12 b/T < b, and the exact error (11/T + 1/T^2 + 1/T) b < b
T12 = next(T for T in range(1, 100) if Fr(12, T) < 1)
Tex = next(T for T in range(1, 100) if loss(T * T, Fr(1, T)) + Fr(1, T) < 1)
bmin = (32 * T12 ** 4) ** 5
out.append(f"12/T < 1 first at T={T12}; exact loss+eta < 1 first at T={Tex}; least b then (32*13^4)^5 = {bmin} "
           f"(~{float(bmin):.4e}, {len(str(bmin))} digits)")
for T in (1, 2, 12, 13, 64, 1000):
    out.append(f"  T={T}: b >= (32T^4)^5 = {float((32 * T ** 4) ** 5):.4e}; error 12b/T = {float(Fr(12, T)):.4f} b; "
               f"#E <= B/{4 * T * T}")

# `uniform` with free D, P, rho, eta: least P (b >= P^5) at which BOTH the error (loss+eta) b < b
# and the exceptional bound 256 D^2 B/(P^2 eta^2) < 7B/8 (the largest n allowed: n <= B - A <= 7B/8).
# For fixed D the best rho is 2/sqrt(D): loss_min = 8/sqrt(D) + 1/D. Exact test with rational rho.
def best_rational_loss(D):
    # rho = 2/s with s a rational close to sqrt(D): try floor and ceil of 1000 sqrt(D)/1000
    best = None
    r = isqrt(D * 10**8)
    for s_num in (r, r + 1):
        rho = Fr(2 * 10**4, s_num)
        L = loss(D, rho)
        if best is None or L < best[0]:
            best = (L, rho)
    return best


Dmin_err = next(D for D in range(1, 10**4) if best_rational_loss(D)[0] < 1)
out.append(f"`uniform`/`discrepancy`: loss(D,rho) < 1 for some rho first at D={Dmin_err} "
           f"(loss={float(best_rational_loss(Dmin_err)[0]):.6f}); then P >= 32D = {32 * Dmin_err}, "
           f"b >= {float((32 * Dmin_err) ** 5):.4e}, and eta < {float(1 - best_rational_loss(Dmin_err)[0]):.2e}")
best = None
for D in range(Dmin_err, 20000):
    L, rho = best_rational_loss(D)
    if L >= 1:
        continue
    # need eta < 1 - L and P^2 eta^2 > 256 D^2 * 8/7  -> P > 16 D sqrt(8/7) / eta; take eta -> 1 - L
    # exact: smallest integer P >= 32 D with P^2 (1-L)^2 * 7 > 256 D^2 * 8
    gap = 1 - L
    X = Fr(256 * D * D * 8) / (7 * gap * gap)  # need P^2 > X
    P = max(32 * D, isqrt(X.numerator // X.denominator))
    while Fr(P * P) <= X:
        P += 1
    if best is None or P < best[1]:
        best = (D, P, rho, L)
D, P, rho, L = best
out.append(f"`uniform` says more than the trivial bound in both parts from P={P} (D={D}, rho={rho}, loss={float(L):.4f},"
           f" eta just below {float(1 - L):.4f}): b >= P^5 = {P ** 5} (~{float(P ** 5):.3e})")

# the grid 521, D = 512, rho = 1/12
out.append(f"grid 521, D=512, rho=1/12: loss = {loss(512, Fr(1, 12))} = {float(loss(512, Fr(1, 12))):.6f} "
           f"(the notes' 0.35612; optimum over rho: {float(8 / 512 ** 0.5 + 1 / 512):.6f} at rho = 2/sqrt(512))")

# the counts of the contributed controls, from their parameter lists (my own enumeration)
cuts = [(i, j) for i in range(-17, 18) for j in range(17)]
arcs = 3 * 3 * len(cuts) + len(cuts[::9])
kern = sum(1 for D in (1, 4, 13, 256) for rho in (1, 2) for i in range(-4, 21) for L in range(17))
par = sum(len([(u, v) for v in range(b + 1) for u in range(v + 1)]) for b in (16, 21) for q in (0, 1) for j in range(3))
out.append(f"contributed counts by enumeration: arcs {arcs} (3 samples x 3 D x 595 + 67), kernel majorants {kern}, "
           f"parent subintervals {par}, scales 5")
print("\n".join(out))
