#!/usr/bin/env python3
"""Referee B, PR 330: cases where 1/H + 832/sqrt(H beta K) is BELOW the trivial bound 1 (H beta K > 692,224 H^2/(H-1)^2),
stationary ones included, by the lag form Q = 1/H + (2/H^2) sum_{l<H} (H-l) * 4 int_{1/2}^{3/4} cos(2 pi l beta g(t)) dt,
each integral by composite 10-point Gauss-Legendre with panels ~ 40 per oscillation, repeated with double the panels
(the difference is the stated error estimate). Standard library only; size limit on the panel count."""
import math
MAXP = 3_000_000

def gl_nodes(m):
    xs, ws = [], []
    for i in range(1, m + 1):
        x = math.cos(math.pi * (i - 0.25) / (m + 0.5))
        for _ in range(100):
            p0, p1 = 1.0, x
            for k in range(2, m + 1):
                p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            dp = m * (x * p1 - p0) / (x * x - 1)
            dx = p1 / dp; x -= dx
            if abs(dx) < 1e-16: break
        xs.append(x); ws.append(2 / ((1 - x * x) * dp * dp))
    return xs, ws
XS, WS = gl_nodes(10)

def cosint(lam, u, v, P):
    # int_{1/2}^{3/4} cos(lam * (2ut + 3vt^2)) dt; phase reduced exactly enough: lam*g computed in float, |lam g| < 1e8
    a, b = 0.5, 0.75; h = (b - a) / P; tot = 0.0
    for p in range(P):
        c = a + (p + 0.5) * h; s = 0.0
        for x, w in zip(XS, WS):
            t = c + 0.5 * h * x
            s += w * math.cos(lam * (2 * u * t + 3 * v * t * t))
        tot += s * 0.5 * h
    return tot

def Q(H, beta, u, v):
    gs = [2 * u * t + 3 * v * t * t for t in [0.5 + 0.25 * i / 1000 for i in range(1001)]]
    rng = max(gs) - min(gs)
    tot1 = tot2 = 1.0 / H
    for l in range(1, H):
        osc = l * beta * rng + 10
        P = max(200, int(4 * osc))
        if 2 * P > MAXP: raise SystemExit("size limit")
        lam = 2 * math.pi * l * beta
        c1 = cosint(lam, u, v, P); c2 = cosint(lam, u, v, 2 * P)
        tot1 += 2.0 * (H - l) / H ** 2 * 4 * c1; tot2 += 2.0 * (H - l) / H ** 2 * 4 * c2
    return tot2, abs(tot2 - tot1)

for (H, beta, u, v) in [(2, 1e6, -2, 1), (2, 1e6, -9, 5), (3, 1e6, -2, 1), (2, 1e6, 5, -3)]:
    K = max(abs(u), abs(v))
    q, err = Q(H, beta, u, v)
    bnd = 1 / H + 832 / math.sqrt(H * beta * K)
    print(f"H={H} beta={beta:g} k=({u},{v}): Q = {q:.12f} (error estimate {err:.1e}); bound {bnd:.6f}; "
          f"holds {q <= bnd}; bound below 1: {bnd < 1}; implied C = {(q - 1/H)*math.sqrt(H*beta*K):.4f}")
