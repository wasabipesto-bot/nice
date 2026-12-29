"""Exact thresholds for point (e): lower bound of full_hit has content iff a*L > K*|X||Y|.
Idealised: a = lam^(2n)*|X||Y|, L = lam*p (D = 0). Then content iff p > K*lam^-(2n+1);
relative loss <= 1/10 iff p >= 10*K*lam^-(2n+1). Exact rationals; reports floor(log10) bracket."""
from fractions import Fraction as Fr

def ilog10_bracket(q):  # largest m with 10^m <= q
    m = len(str(q.numerator // q.denominator)) - 1
    while Fr(10) ** (m + 1) <= q: m += 1
    while Fr(10) ** m > q: m -= 1
    return m

def lead(q, m):  # q / 10^m to 4 digits
    return float(q / Fr(10) ** m)

n = 800
for lam in (Fr(3, 4), Fr(4, 5), Fr(1)):
    for f in (n, 1, 0):
        K = n * n + 5 * n * f + 2 * n + 1
        for factor in (1, 10):
            thr = factor * K / lam ** (2 * n + 1)
            m = ilog10_bracket(thr)
            print(f"lam={lam} |F|={f} K={K} factor={factor}: p > {lead(thr, m):.4f}e{m}")
# also the loss term alone relative to scale p|X||Y| (the notes' scale): K/p
print("K at |F|=n:", n*n + 5*n*n + 2*n + 1)
