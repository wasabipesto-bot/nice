"""Turn-1 finite prediction (b = 97, L = 20, k = 1): exact rational solve of the one-coordinate marginal system for the
corrected density V(z) * sum_i u(z_i), V supported on digit sum == s + m (mod 2m). Stdlib only (Fractions)."""
from fractions import Fraction as F
b, L, q = 97, 20, 192
A = list(range(b)); D = [19*j + t for j in range(5) for t in (0, 1, 4, 6)]
s = sum(D) % q; t = (s + 96) % q
assert (s, t) == (47, 143) and len(set(D)) == 20 and max(D) < b
def tables(alph, n):
    C = [[1] + [0]*(q-1)]
    for _ in range(n):
        o = C[-1]; C.append([sum(o[(r-d) % q] for d in alph) for r in range(q)])
    return C
C = tables(A, L); H = tables(D, L)
M = [[(C[19][(t-x) % q] if x == d else 0) + 19*C[18][(t-x-d) % q] for d in A] for x in A]
rhs = [F(C[19][(s-x) % q] + C[19][(t-x) % q], 2) for x in A]
# Gaussian elimination over Q
n = b; aug = [[F(v) for v in row] + [rhs[i]] for i, row in enumerate(M)]
for c in range(n):
    p = next(r for r in range(c, n) if aug[r][c] != 0); aug[c], aug[p] = aug[p], aug[c]
    piv = aug[c][c]; aug[c] = [v / piv for v in aug[c]]
    for r in range(n):
        if r != c and aug[r][c] != 0:
            f = aug[r][c]; aug[r] = [vr - f*vc for vr, vc in zip(aug[r], aug[c])]
u = [aug[i][n] for i in range(n)]
assert all(sum(M[x][d]*u[d] for d in A) == rhs[x] for x in A)
print("min u, max u:", float(min(u)), float(max(u)), "all positive:", min(u) > 0)
print("correction range L*min u, L*max u:", float(L*min(u)), float(L*max(u)),
      "inside (0.978, 1.022):", L*min(u) > F(978, 1000) and L*max(u) < F(1022, 1000))
ratio = 2*L*sum(u[d]*H[19][(t-d) % q] for d in D) / F(H[20][s] + H[20][t])
print("D^L membership ratio corrected/model:", float(ratio), "within 6%:", abs(ratio-1) < F(6, 100))
# total mass check: sum over all words of V*sum u equals mass of W
tot_mu = 2*96*L*sum(u[d]*C[19][(t-d) % q] for d in A); tot_nu = 96*(C[20][s] + C[20][t])
print("total mass equal:", tot_mu == tot_nu)
print("permutations surviving (sum D == t mod 192):", sum(D) % q == t)
