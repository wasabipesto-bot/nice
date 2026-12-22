#!/usr/bin/env python3
"""Theorem 4 closed form w_k >= (b/(2ek))^(k/2) / (2e sqrt(b+1)) against exact w_k, even k <= b."""
import sys, math
sys.path.insert(0, __import__("os").path.dirname(__file__))
from bounds import w_direct
worst = 1e9; bad = []
for b in list(range(2, 61)) + [100, 150]:
    for k in range(2, b + 1, 2):
        w = w_direct(b, k)
        lw = math.log(w.numerator) - math.log(w.denominator)
        lb = (k / 2) * math.log(b / (2 * math.e * k)) - math.log(2 * math.e * math.sqrt(b + 1))
        y = math.sqrt(k / (2 * b)); t = b / (1 + y)
        gam = math.log(math.comb(b, k)) + k * math.log(y) - t + (b + 1) * math.log(t) - math.lgamma(b + 2)
        if not (lb <= gam + 1e-9 <= lw + 2e-9):
            bad.append((b, k, lb, gam, lw))
        if b >= 8: worst = min(worst, lw - lb)
print("violations (b,k,closed,gammatail,exact):", bad[:10], len(bad))
print(f"min over b>=8 of ln w_k - closed form = {worst:.3f}")
