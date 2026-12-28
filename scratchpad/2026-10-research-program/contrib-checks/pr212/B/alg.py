# §5/§6 algebra, own code: ord_p of the off-diagonal t^2 numerator with every low-word perturbation; mutants.
import random
rng = random.Random(11)
def ordp(n, p):
    if n == 0: return 10**9
    v = 0
    while n % p == 0: n //= p; v += 1
    return v
bad = 0; tot = 0; mut_cancel = 0; mut_tot = 0; fm_bad = 0; fm_mut = 0
for p in (5, 7, 11, 13):
    for Q in (2, 6, 10, 12):
        if Q % p == 0: continue
        b = p * Q
        for s in range(3, 9):
            for m in range(1, s):
                for trial in range(4):
                    # U = sum k_j b^j over j in A, |k_j| < p, first nonzero at j0
                    j0 = rng.randrange(0, s)
                    ks = {j: rng.randrange(-(p - 1), p) for j in range(j0 + 1, s)}
                    k0 = rng.choice([x for x in range(-(p - 1), p) if x])
                    U = k0 * b**j0 + sum(k * b**j for j, k in ks.items())
                    if ordp(U, p) != j0: fm_bad += 1
                    # mutant: |k0| = p breaks first_mode
                    Um = p * b**j0 + sum(k * b**j for j, k in ks.items())
                    fm_mut += ordp(Um, p) != j0
                    dz = rng.randrange(1, p**m) * rng.choice((1, -1)); v = ordp(dz, p)
                    a0 = rng.randrange(1, p); z = rng.randrange(p**m); z2 = (z - dz)
                    # exact t^2 coefficient over p^(3s) of U[(a0+p^(s-m)z+pt)^3 - (a0+p^(s-m)z2+pt)^3]
                    num = U * 3 * (p**(s - m) * z - p**(s - m) * z2) * p**2
                    # four low-word frequencies xi in Z/p^s: t^2 coefficients over p^s, lifted to p^(3s)
                    for rep in range(3):
                        xi = [rng.randrange(p**s) for _ in range(4)]
                        add = (xi[0] * Q**s * p**2 + xi[1] * 3 * Q**(2 * s) * (a0 + p**(s - m) * z) * p**2
                               - xi[2] * Q**s * p**2 - xi[3] * 3 * Q**(2 * s) * (a0 + p**(s - m) * z2) * p**2) * p**(2 * s)
                        tot += 1
                        D = 3 * s - ordp(num + add, p)
                        if not (D == 2 * s + m - j0 - v - 2 and D > s - 2): bad += 1
                    # mutant: a perturbation with denominator p^D itself (outside the low-word family) can cancel
                    D0 = 3 * s - ordp(num, p)
                    unit = (num // p**(3 * s - D0)) % p
                    mut_tot += 1
                    if ordp(num - unit * p**(3 * s - D0), p) > 3 * s - D0: mut_cancel += 1
print("off-diagonal denominator: cases", tot, "failures", bad)
print("first_mode: failures", fm_bad, "; mutant |k0| = p: ord changed in", fm_mut, "cases")
print("mutant perturbation of denominator p^D: cancels the leading term in", mut_cancel, "of", mut_tot)
