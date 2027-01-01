#!/usr/bin/env python3
# pr328 referee B: the contributed controls (check.py, read not run) reproduced number by number with own code.
# Counts in exact rationals; the numerical controls in double precision with own Gauss-Legendre quadrature
# (numpy-free: nodes by Newton), tolerance stated per line.
import math, cmath
from fractions import Fraction as Q

def cl(x): return -((-x.numerator) // x.denominator)

def counts_direct(N, xi, M):
    w = Q(1, 4 * M)
    lo, hi = cl(N / 2 - xi), cl(3 * N / 4 - xi)
    # direct membership over a wide range, independent of the ceiling formula
    mem = [j for j in range(lo - 10, hi + 10) if Q(1, 2) <= (j + xi) / N < Q(3, 4)]
    assert mem == list(range(lo, hi))
    cs = [0] * M
    for j in mem:
        t = (j + xi) / N
        s = (t - Q(1, 2)) / w; s = s.numerator // s.denominator
        cs[s] += 1
    for s in range(M):
        x = N * (Q(1, 2) + s * w) - xi
        assert cs[s] == cl(x + N * w) - cl(x)
    return cs

total = unequal = fail = 0
for M in range(1, 11):
    w = Q(1, 4 * M)
    for i in range(12):
        N = 8 * M + Q(5 * i, 3)
        fr = lambda x: x - (x.numerator // x.denominator)
        for xi in (Q(0), Q(1, 3), Q(-7, 4), Q(13, 5), fr(N / 2), fr(3 * N / 4)):
            cs = counts_direct(N, xi, M)
            n = sum(cs); total += 1
            if len(set(cs)) > 1: unequal += 1
            d = [Q(c, n) - 4 * w for c in cs]
            if not (sum(d) == 0 and max(abs(x) for x in d) <= 16 / N and sum(abs(x) for x in d) <= 4 / (N * w)
                    and 4 * sum(abs(x) for x in d) <= 16 / (N * w)):
                fail += 1
print('control 1: %d cases, %d unequal count vectors, %d failures of the three bounds' % (total, unequal, fail))
print('control 2: N=24, M=3, xi=0:', counts_direct(Q(24), Q(0), 3), '; N=28:', counts_direct(Q(28), Q(0), 3))

def gl(n):
    out = []
    for i in range(1, n + 1):
        x = math.cos(math.pi * (i - 0.25) / (n + 0.5))
        for _ in range(100):
            p0, p1 = 1.0, x
            for k in range(2, n + 1): p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            dp = n * (x * p1 - p0) / (x * x - 1); dx = p1 / dp; x -= dx
            if abs(dx) < 1e-16: break
        p0, p1 = 1.0, x
        for k in range(2, n + 1): p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
        dp = n * (x * p1 - p0) / (x * x - 1)
        out.append((x, 2 / ((1 - x * x) * dp * dp)))
    return out
G16 = gl(16)
def integ(f, lo=0.5, hi=0.75, sub=64):
    h = (hi - lo) / sub; s = 0.0
    for k in range(sub):
        m = lo + (k + 0.5) * h
        for x, wt in G16: s += wt * f(m + x * h / 2) * h / 2
    return s
def p2(t, H, beta, k):
    return abs(sum(cmath.exp(2j * math.pi * h * beta * (2 * k[0] * t + 3 * k[1] * t * t)) for h in range(H)) / H) ** 2

for beta in (-1.25, 0.5, 1.75):
    x = 4 * math.pi * beta
    exact = 0.5 + 2 * (math.sin(0.75 * x) - math.sin(0.5 * x)) / x
    mine = 4 * integ(lambda t: p2(t, 2, beta, (1, 0)))
    mid = sum(p2(0.5 + (j + 0.5) / (4 * 4096), 2, beta, (1, 0)) for j in range(4096)) / 4096
    print('control 3: H=2 k=(1,0) beta=%5.2f: closed form %.15f, own GL %.15f (diff %.1e), 4096-midpoint diff %.1e'
          % (beta, exact, mine, abs(mine - exact), abs(mid - exact)))
print('control 4: constant diagonals: H=1 beta=-1 k=(2,1): 4*int = %.15f; H=5 beta=0 k=(-1,2): %.15f'
      % (4 * integ(lambda t: p2(t, 1, -1, (2, 1))), 4 * integ(lambda t: p2(t, 5, 0, (-1, 2)))))
terms = {(0, 0): 0.5j, (-2, 1): 0.3 - 0.1j, (1, 0): -0.4, (1, -1): 0.2j}
H, beta = 3, -0.375
def F(x, y): return sum(a * cmath.exp(2j * math.pi * (u * x + v * y)) for (u, v), a in terms.items())
def direct(t):  # spatial grid mean of |A(t,.)|^2 on the 5x5 grid (5 > 2D = 4)
    return sum(abs(sum(F(x / 5 + h * beta * 2 * t, y / 5 + h * beta * 3 * t * t) for h in range(H)) / H) ** 2
               for x in range(5) for y in range(5)) / 25
def E(t): return sum(abs(a) ** 2 * p2(t, H, beta, k) for k, a in terms.items())
S = sum(abs(a) ** 2 * 4 * integ(lambda t, k=k: p2(t, H, beta, k)) for k, a in terms.items())
S_direct = 4 * integ(direct, sub=32)
S_mid256 = sum(E(0.5 + (j + 0.5) / 1024) for j in range(256)) / 256
print('control 5: mixed modes: S (GL, per mode) %.15f; 4*int of the 5x5 spatial mean %.15f (diff %.1e); '
      '256-midpoint rule diff %.1e' % (S, S_direct, abs(S - S_direct), abs(S_mid256 - S)))
vs = [E(0.5 + (j + 0.5) / 12) for j in range(3)]
cs = counts_direct(Q(28), Q(0), 3)
print('control 6: wrong weights, N=28 M=3: sum P_s E(c_s) = %.12f, equal weights %.12f, difference %.3e'
      % (sum(c * v for c, v in zip(cs, vs)) / 7, sum(vs) / 3, abs(sum(c * v for c, v in zip(cs, vs)) / 7 - sum(vs) / 3)))
print('control 7: the four omitted: 4*int 1 = %.15f, without the four %.15f' % (4 * integ(lambda t: 1.0), integ(lambda t: 1.0)))
