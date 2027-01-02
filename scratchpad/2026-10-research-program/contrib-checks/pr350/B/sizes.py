"""Referee B, pull request 350: exact arithmetic for the substitutions, thresholds and mutants."""
from fractions import Fraction as Fr
from math import isqrt


def loss(D, rho):
    return 2 * rho + Fr(1, D) + Fr(8) / (D * rho)


# 1. the substitution of `intervals` (read in PIRecord/loss_scale): D = T^2, P = 32 T^4, rho = eta = 1/T
worst_room = None
for T in range(1, 5001):
    D, P, rho, eta = T * T, 32 * T ** 4, Fr(1, T), Fr(1, T)
    assert 32 * D <= P
    tot = loss(D, rho) + eta
    assert tot == Fr(11, T) + Fr(1, T * T)
    assert tot <= Fr(12, T)
    assert loss(D, rho) <= Fr(11, T)
    # exceptional count: P^2 #E eta^2 <= 256 D^2 B  <=>  4 T^2 #E <= B
    assert Fr(256 * D * D) / (P * P * eta * eta) == Fr(1, 4 * T * T)
print("substitution D=T^2, P=32T^4, rho=eta=1/T, T=1..5000: loss+eta = 11/T + 1/T^2 <= 12/T "
      "(equality only at T=1); 256 D^2/(P^2 eta^2) = 1/(4T^2) exactly")
T = 5
print(f"  coordinator's guess rho = 2/T at T={T}: loss+eta = {loss(T*T, Fr(2, T)) + Fr(1, T)} "
      f"(= 9/T + 1/T^2 = {Fr(9, T) + Fr(1, T*T)}); the Lean text uses rho = 1/T")

# 2. from which T the error 12b/T is below the trivial bound: |sum w f - l W| <= W <= v - u <= b
T0 = next(T for T in range(1, 100) if Fr(12, T) < 1)
b0 = (32 * T0 ** 4) ** 5
print(f"12b/T < b first at T = {T0}; least b there = (32*{T0}^4)^5 = {b0} (about {float(b0):.3e}, "
      f"{len(str(b0))} digits); at T=12 the bound equals b")
for T in (13, 20, 50, 100):
    b = (32 * T ** 4) ** 5
    print(f"  T={T}: least b = {float(b):.3e}, error 12b/T = {float(Fr(12, T)):.4f} b, #E <= B/{4*T*T}")
# best T for a given b: largest T with (32T^4)^5 <= b
for e10 in (30, 40, 60, 100):
    b = 10 ** e10
    T = 1
    while (32 * (T + 1) ** 4) ** 5 <= b:
        T += 1
    print(f"  b = 10^{e10}: best T = {T}, error {float(Fr(12, T)):.4f} b, #E <= B/{4*T*T}")

# 3. `discrepancy`: the factor loss is below 1 only from D = 66 (at the best rho = 2/sqrt(D))
def best_loss_float(D):
    return 8 / D ** 0.5 + 1 / D
D66 = next(D for D in range(1, 1000) if best_loss_float(D) < 1)
print(f"`discrepancy`: min over rho of loss(D, rho) = 8/sqrt(D) + 1/D; below 1 first at D = {D66} "
      f"({best_loss_float(D66):.6f}); D=65: {best_loss_float(65):.6f}")
for rho in (Fr(16, 65), Fr(1, 4), Fr(8, 33)):
    print(f"  D=66, rho={rho}: loss = {loss(66, rho)} = {float(loss(66, rho)):.6f}")

# 4. `uniform`: least b at which both conclusions say something: loss + eta < 1 and
#    #E <= 256 D^2 B / (P^2 eta^2) < n <= 7B/8 (n <= B - A <= 7B/8); P >= 32 D, P^5 <= b.
best = None
for D in range(66, 3000):
    # rational rho near 2/sqrt(D)
    s = isqrt(D * 10 ** 12)
    rho = Fr(2 * 10 ** 6, s)
    L = loss(D, rho)
    if L >= 1:
        continue
    # need eta < 1 - L and P^2 > 256 D^2 / (eta^2 * 7/8); take eta -> 1 - L from below
    eta = 1 - L
    need = Fr(256 * D * D * 8, 7) / (eta * eta)      # P^2 must exceed this (strictly, eta slightly smaller)
    P = max(32 * D, isqrt(int(need)) + 1)
    while Fr(P * P) <= need:
        P += 1
    b = P ** 5
    if best is None or b < best[0]:
        best = (b, D, rho, P, L)
b, D, rho, P, L = best
print(f"`uniform` says more than the trivial bounds (loss+eta < 1 and 256D^2B/(P^2 eta^2) < 7B/8) first near "
      f"D = {D}, P = {P}: b >= P^5 = {float(b):.3e} (infimum over rational rho near 2/sqrt(D); eta just below "
      f"1 - loss = {float(1 - L):.5f})")

# 5. mutants, arithmetic part
print("mutant 6b/T: for T <= 6 true trivially (deviation <= W <= b <= 6b/T); for T >= 7 the hypothesis needs "
      f"b >= (32*7^4)^5 = {float((32 * 7 ** 4) ** 5):.3e}: not testable; the proof's constant 11/T + 1/T^2 "
      "exceeds 6/T for every T >= 1, so the proof does not give it")
print("mutant 2T^2 in place of 4T^2: 4T^2 #E <= B implies 2T^2 #E <= B: weaker, cannot fail (room, not a pass)")
print("mutant w_r <= 2: power_scale needs |w| <= 1 and digit_mass gives W <= 2b; scaling w = 2w' gives 24b/T; "
      "for T <= 6 the mutant is trivially true (deviation <= 2b <= 12b/T); T >= 7 not reachable")
print(f"mutant P^4 <= b: least admissible instance P = 32, D = 1, b = 32^4 = {32**4}, B >= b, n up to 7B/8 "
      "parents of 2^20 digits each: not computable in full here; see sample.py for information")
# 6. the constant 12 is tight for the chain at T = 1 only
print("room in 12: (12/T) - (11/T + 1/T^2) = (T-1)/T^2; zero at T = 1")
