"""Referee probe of the open lemma of EX/Q-SQUARES.md section 5 at tiny sizes (not a test of an asymptotic statement).
F = prod over all window positions of e(d^2/b) on Z/b^w, W = [mu, lam), mu = L - sigma, lam = L + rho + 1 + kappa.
Prints the four-fold average over r < b^rho, |s| < b^sigma, n in [b^(L-1), b^L), its r = 0 and s = 0 slices'
contributions (each term there is exactly 1), the rest, and max over cyclic intervals J (|J| = b^kappa) of
sum_{h in J} |F^(h)|^2 with F^(h) = b^-w sum_y F(y) e(-hy/b^w).  usage: python3 openlemma.py b L rho sigma kappa"""
import cmath, math, sys
b, L, rho, sigma, kappa = map(int, sys.argv[1:6])
mu = L - sigma; lam = L + rho + 1 + kappa; w = lam - mu; Q = b ** w
def e(x): return cmath.exp(2j * math.pi * x)
F = []
for y in range(Q):
    s, t = 0, y
    for _ in range(w): s += (t % b) ** 2; t //= b
    F.append(e(s / b))
tot = 0; r0 = 0; s0 = 0; cnt = 0
for n in range(b ** (L - 1), b ** L):
    for r in range(b ** rho):
        X = (n * n // b ** mu); Y = ((n + r) ** 2 // b ** mu) - X
        for s in range(-(b ** sigma) + 1, b ** sigma):
            Z = 2 * s * n + s * s * b ** mu
            v = F[X % Q] * F[(X + Y) % Q].conjugate() * F[(X + Z) % Q].conjugate() * F[(X + Y + Z + 2 * r * s) % Q]
            tot += v; cnt += 1
            if r == 0: r0 += v
            elif s == 0: s0 += v
Fh = [sum(F[y] * e(-h * y / Q) for y in range(Q)) / Q for h in range(Q)]
P2 = [abs(x) ** 2 for x in Fh]
J = b ** kappa
cur = sum(P2[:J]); best = cur
for st in range(1, Q):
    cur += P2[(st + J - 1) % Q] - P2[st - 1]; best = max(best, cur)
print(f"b={b} L={L} rho={rho} sigma={sigma} kappa={kappa} w={w}: |avg|={abs(tot)/cnt:.5f} r=0 part={abs(r0)/cnt:.5f} "
      f"s=0,r!=0 part={abs(s0)/cnt:.5f} rest={abs(tot-r0-s0)/cnt:.5f}  maxJ sum|F^|^2={best:.3e}  b^-rho={b**-rho:.4f}")
