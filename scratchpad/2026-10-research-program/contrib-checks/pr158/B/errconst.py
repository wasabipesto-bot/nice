#!/usr/bin/env python3
# Referee B, PR 158: size of the error constant in (3)->(main term) of NOTES §4, measured (floats):
#   S(b) = b * E[1/F_t(0) - 1] at k = L, t = min(k, 1 + max_p floor((2v_p+2delta_p)/e_p)), v_p geometric capped.
# The claim is S(b) = O(1) uniformly in b. Also W(b) = b * (E[F_k(sigma)/F_t(sigma)] - main)/F_k(0) at k = L
# (the quantity that the O(F_k(0)/b) term bounds), exact-in-distribution, float arithmetic.
import math, sys
def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f
def term(m, F):
    if m <= 0: return 0.0
    if F <= 0: return float('inf')
    return math.exp(math.log(m) - math.log(F)) - m
def run(b):
    L = (b + 3) // 5; k = L
    if k < 1: return None
    fac = factor(b)
    def cdf_p(p, e, dl, j, cond_odd=None):
        # Pr(floor((2v+2dl)/e) <= j-1), v = min(ord, k e)
        # floor((2v+2dl)/e) <= j-1  <=>  2v+2dl < j e  <=>  v < (j e - 2 dl)/2  <=> v <= ceil((je-2dl)/2)-1
        m = -(-(j * e - 2 * dl) // 2)   # v must be < m
        if m <= 0: return 0.0
        if m > k * e: return 1.0
        return 1 - p ** (-m)
    # sigma split for even b: condition on v_2 = 0 (sigma=1) or v_2 >= 1 (sigma=0)
    F0 = [1.0] * (k + 1); F1 = [1.0] * (k + 1)
    for j in range(2, k + 1):
        F0[j] = F0[j - 1] * (1 - (2 * (j - 1)) / b); F1[j] = F1[j - 1] * (1 - (2 * (j - 1) - 1) / b)
    def dist(sig):
        # Pr(t <= j, class) for j = 1..k; class: sig in {None (odd b), 1 (v2=0), 0 (v2>=1)}
        out = []
        for j in range(1, k + 1):
            pr = 1.0
            for p, e in fac.items():
                dl = 1 if p == 2 else 0
                if p == 2 and sig == 1:
                    # v2 = 0: term floor(2/e) <= j-1 ?
                    pr *= 0.5 if (2 // e) <= j - 1 else 0.0
                elif p == 2 and sig == 0:
                    pr *= max(0.0, cdf_p(p, e, dl, j) - 0.5)
                else:
                    pr *= cdf_p(p, e, dl, j)
            out.append(pr if j < k else None)
        # Pr(t = j) masses, t = k gets the rest
        tot = 0.5 if sig in (0, 1) else 1.0
        masses = []; prev = 0.0
        for j in range(1, k):
            masses.append(out[j - 1] - prev); prev = out[j - 1]
        masses.append(tot - prev)
        return masses
    if b % 2:
        m = dist(None)
        S = b * sum(term(m[j - 1], F0[j]) for j in range(1, k + 1))
        E = sum(m[j - 1] * F0[k] / F0[j] for j in range(1, k + 1) if m[j-1] > 0); main = F0[k]
    else:
        m1 = dist(1); m0 = dist(0)
        S = b * sum(term(m0[j - 1] + m1[j - 1], F0[j]) for j in range(1, k + 1))
        E = sum((m0[j - 1] * F0[k] / F0[j] if m0[j-1] > 0 else 0) + (m1[j - 1] * F1[k] / F1[j] if m1[j-1] > 0 else 0) for j in range(1, k + 1))
        main = 0.5 * F0[k] + 0.5 * F1[k]
    W = b * (E - main) / F0[k] if F0[k] > 0 else float('nan')
    return L, S, W
bases = list(range(5, 3001)) + list(range(3002, 40001, 4)) + list(range(3000, 40001, 360)) + [2 * 3 * 5 * 7 * 11 * 13, 2 * 3 * 5 * 7 * 11 * 13 * 17, 2**20, 3**12, 2**10 * 3**6, 6 * 10**5, 2 * 3**8 * 5**3]
worst = []
for b in bases:
    r = run(b)
    if r: worst.append((r[2], r[1], b, r[0]))
worst.sort(reverse=True)
print("largest W = b(E[F_L(s)/F_t(s)] - main)/F_L(0) at k = L:")
for w in worst[:12]: print("  b=%d L=%d W=%.4f S=%.4f" % (w[2], w[3], w[0], w[1]))
print("largest S = b E[1/F_t(0)-1]:", max((x[1], x[2]) for x in worst))
for b in bases[-7:]:
    r = run(b); print("  b=%d L=%d S=%.4f W=%.4f" % (b, r[0], r[1], r[2]))
