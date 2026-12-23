"""Independent brute-force check of ol.c's LHS and RHS0 at a tiny size (mode 1, all-flat window).
usage: python3 check_ol.py b L rho sigma kappa"""
import cmath, math, sys
b, L, rho, sigma, kappa = map(int, sys.argv[1:6])
mu = L - sigma; lam = L + rho + 1 + kappa; w = lam - mu; Q = b ** w
def e(x): return cmath.exp(2j * math.pi * x)
def F(y):
    s = 0
    for _ in range(w): s += (y % b) ** 2; y //= b
    return e(s / b)
def X(m): return (m * m // b ** mu) % Q
R = b ** rho; S = b ** sigma
tot = 0; wt = 0
for r in range(1, R):
    for s in range(-(S - 1), S):
        if s == 0: continue
        ww = (1 - r / R) * (1 - abs(s) / S); acc = 0
        for n in range(b ** (L - 1), b ** L):
            t = s * b ** mu
            acc += F(X(n)) * F(X(n + r)).conjugate() * F(X(n + t)).conjugate() * F(X(n + r + t))
        tot += ww * acc / (b ** L - b ** (L - 1)); wt += ww
Fh = [sum(F(y) * e(-h * y / Q) for y in range(Q)) / Q for h in range(Q)]
P = [abs(x) ** 2 for x in Fh]; J = b ** kappa
best = max(sum(P[(st + j) % Q] for j in range(J)) for st in range(Q))
print(f"LHS={abs(tot)/wt:.6e} RHS0={best:.6e} ratio={abs(tot)/wt/best:.4f}")
