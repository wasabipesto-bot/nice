#!/usr/bin/env python3
"""Referee B, PR 332: the contributed controls of check.py reproduced with my own code (check.py not run).
Inner integral: exact q x q grid mean with q = 5 > 2D = 4 (orthogonality of discrete characters);
time integral: composite Simpson, n = 400 for the left side and n = 4000 for the right side."""
import math, cmath
MAXN = 5000
def e(x): return cmath.exp(2j * math.pi * x)
def meanShift(H, beta, a, t, z):
    return sum(c * e(k[0] * (z[0] + h * beta * 2 * t) + k[1] * (z[1] + h * beta * 3 * t * t))
               for h in range(H) for k, c in a.items()) / H
def pulse2(H, beta, t, k):
    return abs(sum(e(h * beta * (2 * k[0] * t + 3 * k[1] * t * t)) for h in range(H)) / H) ** 2
def grid_mean(f, q): return sum(f((j1 / q, j2 / q)) for j1 in range(q) for j2 in range(q)) / q ** 2
def simpson(f, lo, hi, n):
    assert n % 2 == 0 and n <= MAXN
    h = (hi - lo) / n
    return h / 3 * (f(lo) + f(hi) + sum((4 if j % 2 else 2) * f(lo + j * h) for j in range(1, n)))
constant = {(0, 0): 1 + 2j}
opposite = {(-2, 0): 1j, (2, 0): 1 + 1j}
mixed = {(-1, 2): 0.7, (1, -2): 1.5j, (0, 0): -0.5, (-2, 1): 0.25 - 0.1j}
out, worst = [], 0.0
for name, a in (("constant", constant), ("opposite", opposite), ("mixed", mixed)):
    for H, beta in ((1, -3), (4, 0), (2, 0.75), (3, -0.625)):
        lhs = 4 * simpson(lambda t: grid_mean(lambda z: abs(meanShift(H, beta, a, t, z)) ** 2, 5), 0.5, 0.75, 400)
        rhs = sum(abs(c) ** 2 * 4 * simpson(lambda t: pulse2(H, beta, t, k), 0.5, 0.75, 4000) for k, c in a.items())
        worst = max(worst, abs(lhs - rhs))
        out.append(f"{name:8s} H={H} beta={beta:+}: LHS={lhs:.10f} RHS={rhs:.10f} sum|a|^2={sum(abs(c)**2 for c in a.values()):.4f}")
out.append(f"12 comparisons, max |LHS - RHS| = {worst:.1e}")
axis_closed = 0.5 + 2 * (math.sin(0.75 * 1.5 * math.pi) - math.sin(0.5 * 1.5 * math.pi)) / (1.5 * math.pi)
axis_num = 4 * simpson(lambda t: pulse2(2, 0.375, t, (1, 0)), 0.5, 0.75, 4000)
out.append(f"axis k=(1,0), H=2, beta=3/8: closed form 1/2 + 2(sin(9pi/8) - sin(3pi/4))/(3pi/2) = {axis_closed:.12f}; Simpson {axis_num:.12f}; without the factor 4: {axis_num/4:.6f}")
out.append(f"alias q=4, opposite modes (+-2,0), H=1: grid mean {grid_mean(lambda z: abs(meanShift(1, 0, opposite, 0.5, z))**2, 4):.10f}; diagonal {sum(abs(c)**2 for c in opposite.values()):.10f}")
out.append(f"conjugation omitted, constant 1+2i: mean of A^2 = {grid_mean(lambda z: meanShift(1, 0, constant, 0.5, z)**2, 1)}; |A|^2 = 5")
print("\n".join(out))
