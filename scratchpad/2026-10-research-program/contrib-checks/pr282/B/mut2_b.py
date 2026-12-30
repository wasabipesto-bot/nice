"""Referee B, PR 282: further mutants of `cubic` without aliasing (record-like scale, resonant X):
M6: 96 beta K w^2 <= 1 dropped (w = lam * wmax); M7: samples beyond 2w (radius rho*w, w = wmax).
Uses the 90-digit helpers of nv_b.py (path given as argument). Size limit: 120000 samples per case."""
import sys
src = open(sys.argv[1]).read().split("if __name__")[0]
sys.argv = ["x"]
exec(src)


def scan(tag, u, v, K, a, beta, w, rad, xi=F(0)):
    R = 1 / (K * a ** 3); N = R / beta; c = F(-u, 3 * v); Na = N * a
    j0, j1 = close_range(N, xi, c, rad)
    if j1 - j0 + 1 > CASE_CAP: return None
    g = Grid(R, N, xi, u, v, j0, j1)
    best = (D(0), None)
    radii = [F(q, 60) * rad for q in range(61)]
    for (i, k) in subsets(g, c) + [close_range(N, xi, c, r) for r in radii]:
        val, n = g.sumabs(i, k)
        r = val / (1 + 28 * dd(Na))
        if r > best[0]: best = (r, f"s=[{i},{k}] n={n} |sum|={val:.6E}")
    return best, float(Na), float(96 * beta * K * w * w), j1 - j0 + 1


for Na_t in (F(3), F(10), F(30), F(300), F(1000)):
    for sv in (1, -1):
        v = 6 * sv; u = -12 * sv; K = F(18); beta = beta_for(u, v, F(sv))   # X = +-1, resonant; c = 2/3
        a = sqfloor(1 / (beta * K * Na_t), 10 ** 6)
        wmax = sqfloor(1 / (96 * beta * K), 10 ** 6)
        for lam in (1, 2, 4, 8, 16):
            res = scan("M6", u, v, K, a, beta, wmax * lam, 2 * wmax * lam)
            if res:
                (r, info), Na, q, n = res
                print(f"[M6 96bKw^2<=1 dropped] Na={Na:.4g} v={v} w={lam}*wmax (96bKw^2={q:.4g}) samples={n}:"
                      f" max |sum|/(1+28Na) = {r:.12E} {info} -> {'FAILS' if r > 1 else 'holds'}")
        for rho in (4, 8, 16):
            res = scan("M7", u, v, K, a, beta, wmax, rho * wmax)
            if res:
                (r, info), Na, q, n = res
                print(f"[M7 samples to {rho}w] Na={Na:.4g} v={v} samples={n}:"
                      f" max |sum|/(1+28Na) = {r:.12E} {info} -> {'FAILS' if r > 1 else 'holds'}")
# M9: the '1 +' of cubic removed: one sample exactly at the vertex, Na = 1/100
u, v, K, a, R, N, w = -3, 1, F(1), F(1, 100), F(10 ** 6), F(1), F(1, 10 ** 5)
assert R * K * a ** 3 == 1 and 96 * (R / N) * K * w * w <= 1 and K <= 3 * abs(v) <= 6 * K
j0, j1 = close_range(N, F(0), F(-u, 3 * v), 2 * w); g = Grid(R, N, F(0), u, v, j0, j1); val, n = g.sumabs(j0, j1)
print(f"[M9 cubic without '1 +'] n={n} |sum|={val:.6E} against 28Na={float(28*N*a)} -> {'FAILS' if val > 28 * dd(N * a) else 'holds'};"
      f" with '1 +': {float(1 + 28 * N * a)} holds")
# M8: finer search for the largest |sum|/(4/(pi delta)) off (3) (room of the constant 4), w maximal, K = |v|/2
best = (D(0), None)
for delta in (F(1, 6), F(1, 10), F(1, 16), F(1, 30)):
    for eps in (F(1, 10 ** 6), delta / 4):
        for orient in (1, -1):
            for sv in (1, -1):
                v = 10 * sv; u = -24 * sv; K = F(5); c = F(-u, 3 * v)
                mag = 3 + (2 * delta + eps) if orient > 0 else 4 - (2 * delta + eps)
                beta = beta_for(u, v, sv * mag)
                w = sqfloor(delta / (24 * beta * K), 10 ** 7)
                for mult in (F(1, 4), F(1, 2), F(3, 4), 1, F(3, 2), 2, 3, 5, 8):
                    N = F(max(1, round(mult / delta * 10 ** 4 / (4 * w))), 10 ** 4)
                    for xi in (F(0), F(1, 3), F(5, 7)):
                        j0, j1 = close_range(N, xi, c, 2 * w)
                        if j1 - j0 + 1 > CASE_CAP: continue
                        g = Grid(beta * N, N, xi, u, v, j0, j1)
                        for (i, k) in subsets(g, c):
                            val, n = g.sumabs(i, k)
                            r = val / (4 / (PI * dd(delta)))
                            if r > best[0]: best = (r, f"delta={delta} eps={eps} orient={orient} v={v} N={N} xi={xi} s=[{i},{k}] n={n} |sum|={val:.10E}")
print(f"[M8 off (3), finer search] largest |sum|/(4/(pi delta)) = {best[0]:.15E} at {best[1]}")
print(f"terms evaluated: {used}")
print("DONE")
