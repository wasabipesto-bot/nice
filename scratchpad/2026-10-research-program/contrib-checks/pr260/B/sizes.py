"""Exact constants from the recorded formulas (C4.57 K_n, C4.61 rateK, C4.62 coarse and constant)."""
from fractions import Fraction as F
def Kn(n):
    T = 2 * (n + 1)
    return (8 * (F(3, 2) ** T - 1) * T + 4 + 6 * n * n + 2 * n + 1) * F(4, 3) ** (2 * n + 1)
def rateK(n):
    return 3 * n * (Kn(n) + 1) + 4 * n * n * (9 ** (n + 1) + n + 1)
def coarse(n, a):
    return (2 + 4 * 9 ** (n + 1)) * a
def G(n, a):
    return max(rateK(n), 10 * coarse(n, a))
def coeff(n, M):
    return G(n, n) + (4 * n + 1) * 2 * n * (M + 1) * coarse(n, n)
def digits(x):
    return len(str(int(x)))
for n in (1, 2, 3, 10, 800):
    K = coeff(n, 4)
    print("n", n, "M 4: G_n digits", digits(G(n, n)), "rateK>10C", rateK(n) > 10 * coarse(n, n),
          "(4n+1)P_nC_n digits", digits((4*n+1)*2*n*5*coarse(n, n)), "K digits", digits(K),
          "((n+1)P_n)^2", ((n + 1) * 2 * n * 5) ** 2)
K = coeff(800, 4)
print("n=800: 10^775 <= K < 10^776:", 10 ** 775 <= K < 10 ** 776, " K/10^775 ~", float(K / 10 ** 775))
print("share of the Taylor term in K:", float((4*800+1)*2*800*5*coarse(800, 800) / K))
print("n=2 M=4 coeff:", float(coeff(2, 4)))
# temperature: |t|^3 <= p and ((n+1)P_n)^2 <= p => (n+1)|t|P_n/p <= 1 and |t|+t^2 <= p (checked on a grid)
bad = 0
for p in range(8, 400):
    for X in range(0, 25):
        if X * X > p: break
        for tn in range(0, 200):
            t = F(tn, 20)
            if t ** 3 > p: break
            if X * t > p or t + t * t > p: bad += 1
print("temperature grid p 8..399, X=(n+1)P_n 0..24, t step 1/20: failures", bad)
