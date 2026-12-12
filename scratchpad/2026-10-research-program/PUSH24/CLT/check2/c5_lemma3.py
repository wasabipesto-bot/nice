#!/usr/bin/env python3
"""Lemma 3 (b),(c): |f'(t)| on 0<=t<=b (b>=1000) and |f(b)-c0 b| for 10<=b<=10^5, exact-ish (Fractions for small b, floats w/ log1p)."""
import math
from fractions import Fraction as Fr
c0 = math.exp(-1) * (1 - 2 * math.exp(-1))
def f(b, t):
    x = math.exp(t * math.log1p(-1 / b)); y = math.exp(t * math.log1p(-2 / b))
    return b * (x - y) - b * b * (x * x - y) if False else b*(b-1)*y + b*x - b*b*x*x
def fexact(b):
    x = Fr(b-1, b) ** b; y = Fr(b-2, b) ** b
    return b*(b-1)*y + b*x - b*b*x*x
mx = 0
for b in range(10, 400):
    d = abs(float(fexact(b)) - c0 * b); mx = max(mx, d)
print("max |f(b)-c0 b|, 10<=b<400 (exact rationals):", round(mx, 5), " at b=10:", round(float(fexact(10)) - c0*10, 5))
mx2 = 0
for b in list(range(400, 100001, 37)):
    mx2 = max(mx2, abs(f(b, b) - c0 * b))
print("max |f(b)-c0 b|, 400<=b<=1e5 (float):", round(mx2, 5))
for b in (1000, 10**4, 10**6):
    h = 1e-3 * b ** 0  # derivative by symmetric difference with step 0.5
    m = 0; arg = 0
    for i in range(0, 2001):
        t = b * i / 2000
        tp, tm = min(b, t + 0.5), max(0, t - 0.5)
        der = (f(b, tp) - f(b, tm)) / (tp - tm)
        if abs(der) > m: m, arg = abs(der), t / b
    print(f"b={b}: max |f'(t)| on [0,b] = {m:.4f} at t/b={arg:.3f}")
