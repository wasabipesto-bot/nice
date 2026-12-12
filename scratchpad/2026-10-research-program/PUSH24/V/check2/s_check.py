# Theorem R Step 2 (F(theta + P_J) = F(theta) exactly for the feasible residue, phase e(J(t-t_k)/(b-1)) otherwise)
# and Step 3 (sum_{c<d} ||ic/d||^2 >= d/64 for i not 0 mod d), independent re-implementation.
import cmath, math, random
from fractions import Fraction
def digits(x, b):
    out = []
    while x: x, r = divmod(x, b); out.append(r)
    return out
def ilen(x, b): return len(digits(x, b))
rng = random.Random(7)
worst = 0.0
for b, k in [(4, 5), (5, 4), (6, 4), (7, 2), (8, 3), (9, 2)]:
    w = k * b; d = b - 1
    ns = [n for n in range(1, int(b ** (w / 5 + 1)) + 2) if ilen(n * n, b) + ilen(n ** 3, b) == w]
    tk = (k * (b * (b - 1) // 2)) % d
    for t in range(d):
        A = [n for n in ns if (n * n + n ** 3) % d == t]
        if not A: continue
        Ns = []
        for n in A:
            N = [0] * b
            for x in digits(n * n, b) + digits(n ** 3, b): N[x] += 1
            Ns.append(N)
        for _ in range(3):
            th = [rng.random() - 0.5 for _ in range(d)]
            def F(th):
                return sum(cmath.exp(2j * math.pi * sum(th[c] * (N[c] - k) for c in range(d))) for N in Ns)
            f0 = F(th)
            for J in range(1, d):
                f1 = F([th[c] + J * c / d for c in range(d)])
                ph = cmath.exp(2j * math.pi * J * (t - tk) / d)
                worst = max(worst, abs(f1 - ph * f0))
print("Step 2: max |F(th+P_J) - e(J(t-t_k)/d) F(th)| over 6 classes, all residues, 3 th, all J:", "%.2e" % worst)
bad = 0
for d in range(2, 301):
    for i in range(1, d):
        s = sum(min((i * c % d), d - (i * c % d)) ** 2 for c in range(d))  # = d^2 * sum ||ic/d||^2
        if Fraction(s, d * d) < Fraction(d, 64): bad += 1
print("Step 3: violations of sum_c ||ic/d||^2 >= d/64 for 2 <= d <= 300, 0 < i < d:", bad)
