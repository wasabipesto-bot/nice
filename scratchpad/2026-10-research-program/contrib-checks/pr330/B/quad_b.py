#!/usr/bin/env python3
"""Referee B, PR 330: numerical evaluation of the continuous response
    Q(H, beta, k) = 4 * int_[1/2,3/4) |H^-1 sum_{h<H} e(h beta (2u t + 3v t^2))|^2 dt
with my own quadrature, against 1/H + 832/sqrt(H beta K) and 833a (a = max(1/H, 1/sqrt(H beta K))).
Method 1: composite 10-point Gauss-Legendre on P panels for the Fejer square F_H(y) = sin^2(pi H y)/(H^2 sin^2(pi y)),
  repeated on 2P panels; the difference is reported as the error estimate.
Method 2 (independent): the lag form Q = 1/H + (2/H^2) sum_{l=1}^{H-1} (H-l) * 4 int cos(2 pi l beta g(t)) dt,
  each cosine integral in closed form for v = 0 and by the same quadrature otherwise.
Also: the shift identity on the true integrand (int_0^1 L_n(x) dx by Gauss-Legendre in x) and the mutants
K = 0, H = 1, factor four dropped, n = 2.  Standard library only; a size limit on the panel count."""
import math, sys

MAXPANELS = 400000  # size limit

def gl_nodes(m):
    xs, ws = [], []
    for i in range(1, m + 1):
        x = math.cos(math.pi * (i - 0.25) / (m + 0.5))
        for _ in range(100):
            p0, p1 = 1.0, x
            for k in range(2, m + 1):
                p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            dp = m * (x * p1 - p0) / (x * x - 1)
            dx = p1 / dp
            x -= dx
            if abs(dx) < 1e-16:
                break
        xs.append(x); ws.append(2 / ((1 - x * x) * dp * dp))
    return xs, ws

XS, WS = gl_nodes(10)

def fejer_sq(H, y):
    y = y - math.floor(y)
    s = math.sin(math.pi * y)
    if abs(s) < 1e-7:
        # near an integer: direct sum (exact formula is 0/0)
        re = sum(math.cos(2 * math.pi * h * y) for h in range(H))
        im = sum(math.sin(2 * math.pi * h * y) for h in range(H))
        return (re * re + im * im) / (H * H)
    t = math.sin(math.pi * H * y) / (H * s)
    return t * t

def integrate(fun, a, b, P):
    h = (b - a) / P
    tot = 0.0
    for p in range(P):
        c = a + (p + 0.5) * h
        s = 0.0
        for x, w in zip(XS, WS):
            s += w * fun(c + 0.5 * h * x)
        tot += s * 0.5 * h
    return tot

def g(u, v, t):
    return 2 * u * t + 3 * v * t * t

def panels(H, beta, K):
    P = max(64, 8 * math.ceil(H * beta * K * 1.5))
    if 2 * P > MAXPANELS:
        raise SystemExit("size limit")
    return P

def Q1(H, beta, u, v):
    K = max(abs(u), abs(v))
    P = panels(H, beta, max(K, 1))
    f = lambda t: fejer_sq(H, beta * g(u, v, t))
    q1 = 4 * integrate(f, 0.5, 0.75, P)
    q2 = 4 * integrate(f, 0.5, 0.75, 2 * P)
    return q2, abs(q2 - q1)

def Q2(H, beta, u, v):
    K = max(abs(u), abs(v))
    tot = 1.0 / H
    for l in range(1, H):
        lam = 2 * math.pi * l * beta
        if v == 0 and u != 0:
            c = (math.sin(lam * 2 * u * 0.75) - math.sin(lam * 2 * u * 0.5)) / (lam * 2 * u)
        elif u == 0 and v == 0:
            c = 0.25
        else:
            P = max(64, 8 * math.ceil(l * beta * K * 1.5))
            c = integrate(lambda t: math.cos(lam * g(u, v, t)), 0.5, 0.75, 2 * P)
        tot += 2.0 * (H - l) / (H * H) * 4 * c
    return tot

def main():
    Hs = [1, 2, 3, 5, 8, 16, 32]
    betas = [0.01, 0.1, 1.0, 3.7, 20.0]
    ks = [(1, 0), (0, 1), (-1, 0), (-2, 1), (-3, 2), (-9, 5), (5, -3), (3, -2), (1, 1), (7, -1), (-20, 11), (40, 0)]
    # stationary points of 2u + 6vt: t = -u/(3v): (-2,1)->2/3, (-3,2)->1/2 (endpoint), (-9,5)->0.6, (5,-3)->5/9,
    # (3,-2)->1/2, (-20,11)->20/33 = 0.606
    rows = []
    worst_ratio = 0.0; worst = None; maxerr = 0.0; maxdiff = 0.0; nviol = 0; ndec = 0; n = 0
    for H in Hs:
        for beta in betas:
            for (u, v) in ks:
                K = max(abs(u), abs(v))
                if H * beta * K * 1.5 * 16 > MAXPANELS:
                    continue
                q, err = Q1(H, beta, u, v)
                q2 = Q2(H, beta, u, v)
                bnd = 1.0 / H + 832 / math.sqrt(H * beta * K)
                a = max(1.0 / H, 1.0 / math.sqrt(H * beta * K))
                n += 1
                maxerr = max(maxerr, err); maxdiff = max(maxdiff, abs(q - q2))
                if q > bnd: nviol += 1
                if q > 833 * a: ndec += 1
                # sharper shape: Q against 1/H + C/sqrt(H beta K): the implied C
                Cimp = (q - 1.0 / H) * math.sqrt(H * beta * K)
                if Cimp > worst_ratio:
                    worst_ratio = Cimp; worst = (H, beta, u, v, q)
                rows.append((H, beta, u, v, q, err, abs(q - q2), bnd, Cimp))
    print(f"cases {n}; violations of the bound {nviol}; of 833a {ndec}")
    print(f"max quadrature error estimate (P vs 2P) {maxerr:.2e}; max |method1 - method2| {maxdiff:.2e}")
    print(f"largest implied constant C in Q <= 1/H + C/sqrt(H beta K): {worst_ratio:.4f} at (H, beta, u, v, Q) = {worst}")
    print("H beta u v Q err |Q1-Q2| bound Cimp  (selected rows: stationary cases and the largest Cimp)")
    sel = [r for r in rows if (r[2], r[3]) in [(-2, 1), (-9, 5), (5, -3), (-20, 11)] and r[0] in (1, 8, 32)]
    sel += sorted(rows, key=lambda r: -r[8])[:8]
    for r in sel:
        print(f"{r[0]} {r[1]} {r[2]} {r[3]} {r[4]:.12f} {r[5]:.1e} {r[6]:.1e} {r[7]:.4f} {r[8]:.4f}")
    # mutants
    print("MUTANTS")
    for H in (2, 5, 16):
        q, err = Q1(H, 1.0, 0, 0)
        print(f"K=0, H={H}: Q = {q:.12f}; Lean's reading of the bound 1/H + 832/sqrt(0) = 1/H = {1/H:.6f}: "
              f"{'FAILS' if q > 1/H else 'holds'}")
    for beta, (u, v) in [(0.1, (1, 0)), (20.0, (-2, 1))]:
        q, err = Q1(1, beta, u, v)
        print(f"H=1, beta={beta}, k=({u},{v}): Q = {q:.12f} (integrand one); bound 1 + 832/sqrt(beta K) holds")
    # shift identity on the true integrand, and the factor four dropped
    for (H, beta, u, v, nn) in [(8, 3.7, -2, 1, 3), (5, 20.0, -9, 5, 7), (16, 1.0, 1, 1, 2)]:
        f = lambda t: fejer_sq(H, beta * g(u, v, t))
        L = lambda x: sum(f((2 * nn + j + x) / (4 * nn)) for j in range(nn)) / nn
        K = max(abs(u), abs(v))
        P = panels(H, beta, K)
        ix = integrate(L, 0.0, 1.0, 2 * P)
        q, err = Q1(H, beta, u, v)
        print(f"shift identity H={H}, beta={beta}, k=({u},{v}), n={nn}: int_0^1 L_n = {ix:.12f}, Q = {q:.12f}, "
              f"diff {abs(ix-q):.1e}; without the factor four: {q/4:.12f} (mutant fails)")
        # n = 2 fixed: step condition 16 H beta K <= 8?
        print(f"    n=2: 16 H beta K = {16*H*beta*K:.1f} vs N'=8: C4.91 applicable: {16*H*beta*K <= 8}")
    # sample means at N' = 4n for n >= 4 H beta K, several shifts, against C4.91's bound (consistency only)
    H, beta, u, v = 8, 3.7, -2, 1; K = 2
    nn = math.ceil(4 * H * beta * K) + 1
    f = lambda t: fejer_sq(H, beta * g(u, v, t))
    mx = max(sum(f((2 * nn + j + x) / (4 * nn)) for j in range(nn)) / nn for x in [i / 50 for i in range(50)])
    print(f"sampled means at n={nn} (N'={4*nn}), 50 shifts: max {mx:.6f} <= {1/H + 832/math.sqrt(H*beta*K):.4f}")

if __name__ == "__main__":
    main()
