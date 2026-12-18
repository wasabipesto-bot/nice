# referee B, PR 60: my own evaluation of the pass-1 and pass-2 inequalities of PROOF.md §2.2-2.3 at m = M = 1e16,
# from the formulas of XII15 §§5-8 (Prop. 1 (L1), Prop. 2 (L2)), with the contribution's parameters.
# Upper bounds for S_0, S_1/2 by N explicit terms plus the tails 2/(pi^2 b' N) and 4/(pi^2 b' sqrt N);
# double precision, then a relative safety factor 1e-9 on every side (the margins below are >= 1e-3 relative).
# Also: least m at which each row still holds (bisection on log m, same trapezoids re-derived at that m).
import math, sys
N = int(sys.argv[1]) if len(sys.argv) > 1 else 100000
pi = math.pi
def S(h, a, bp):
    s = 0.0
    for n in range(1, N + 1):
        s += n ** h * abs(math.sin(pi * a * n) * math.sin(pi * bp * n)) / (n * n)
    s = 2 * s / (pi * pi * bp)
    tail = 2 / (pi * pi * bp * N) if h == 0 else 4 / (pi * pi * bp * math.sqrt(N))
    return s + tail
cache = {}
def Sc(h, a, bp):
    k = (h, round(a, 15), round(bp, 15))
    if k not in cache: cache[k] = S(h, a, bp)
    return cache[k]
def B01(w, gb, p, gc):
    u0, u1 = Sc(0, w, gb), Sc(0.5, w, gb); v0, v1 = Sc(0, p, gc), Sc(0.5, p, gc)
    B0 = (w + u0) * (1 - p + v0) - w * (1 - p)
    B1 = u1 * (1 - p + v0) + (w + u0) * v1
    return B0, B1
alpha = 0.0888; iota = 0.088799; s0 = 0.04439
D = {1: 1, 4: 8, 8: 8, 9: 27}
def check_trap(g, w, gb, p, gc, extra=""):
    ok = 0 < gb <= w and 0 < gc <= p and w + gb < 1 and p + gc < 1
    return ok
def pass1(g, M):
    Q1, kappa, a0, beta, gamma = 80, 400, 0.026, 0.012, 0.009
    e1 = 1 / (kappa * s0)
    Lam = a0 * (1 - pi ** 2 * e1 ** 2 / 6) - (1 + pi ** 2 * e1 ** 2 / 4) / (3 * a0 * Q1 ** 2)
    w = g * (iota - beta); p = g * (a0 + gamma + 2 / M)
    assert check_trap(g, w, g * beta, p, g * gamma) and g * a0 < 1 and M > D[g] * Q1
    B0, B1 = B01(w, g * beta, p, g * gamma)
    T = s0 * M
    lhs = (w - p) * Lam
    rhs = (D[g] / M) ** 0.25 * B1 + math.sqrt(M) * B0 / T
    return lhs * (1 - 1e-9), rhs * (1 + 1e-9), B0, B1
def pass2(g, Qlo, Qhi, Ulo, Uhi, rho, x0, y0, z0, M):
    a1 = alpha - 2 * rho - 9 / M
    v0p = max(0.0, 1 - a1 * Ulo) / (2 * Qlo) + Uhi / (2 * M)
    room = iota - v0p
    beta, gamma, nu = x0 * room, y0 * room, z0 * room
    p = g * (v0p + nu + gamma + 2 / M); w = g * (iota - beta)
    ok = check_trap(g, w, g * beta, p, g * gamma) and g * (v0p + nu) < 1 and M >= Qhi ** 2 * max(D[g], g ** 4 / D[g])
    T2 = M * min(nu / Uhi, rho / Qhi) - 1
    if T2 < 1: ok = False
    B0, B1 = B01(w, g * beta, p, g * gamma)
    lhs = w - p
    rhs = math.sqrt(Qhi) * (D[g] / M) ** 0.25 * B1 + math.sqrt(M) * B0 / T2
    return lhs * (1 - 1e-9), rhs * (1 + 1e-9), ok, B0, B1
dash = (0.0005, 0.23, 0.23, 0.09)
rows = [(1, 80, 248, 1, 900, (0.006, .25, .18, .06)), (1, 40, 79, 1, 900, (0.003, .22, .19, .08)),
        (1, 16, 39, 1, 900, (0.002, .20, .18, .10))]
for g in (4, 8, 9): rows.append((g, 16, 80, 1, 400, dash))
for g in (1, 4, 8, 9): rows.append((g, 1, 15, 12, 900 if g == 1 else 400, dash))
for g in (1, 4, 8, 9): rows.append((g, 12, 15, 1, 11, dash))
rows.append((1, 6, 15, 6, 11, dash))
for g in (4, 8, 9): rows.append((g, 6, 15, 3, 11, dash))
for g in (4, 9): rows.append((g, 3, 5, 6, 11, dash))
M0 = 1e16
print("N =", N)
print("pass 1 (lhs (w-p)Lam_-, rhs Err(1,T), must be lhs > rhs):")
for g in (4, 8, 9):
    l, r, B0, B1 = pass1(g, M0)
    lo, hi = 1e8, 1e16
    for _ in range(60):
        mid = math.sqrt(lo * hi); rr = (D[g] / mid) ** 0.25 * B1 + B0 / (s0 * math.sqrt(mid))
        if l > rr: hi = mid
        else: lo = mid
    print(f"  least m ~ {hi:.3g}"); print(f"  g={g}: lhs {l*1e6:.1f}e-6  rhs {r*1e6:.1f}e-6  ratio {l/r:.4f}  B0 {B0:.3f} B1 {B1:.3f}")
print("pass 2 (lhs w-p, rhs Err(Q+,T2), must be lhs > rhs):")
for (g, Ql, Qh, Ul, Uh, par) in rows:
    l, r, ok, B0, B1 = pass2(g, Ql, Qh, Ul, Uh, *par, M0)
    # least m (power of 10 grid, then bisection) at which the same rule still gives lhs > rhs
    lo, hi = 1e8, 1e16
    rho, x0, y0, z0 = par
    room = iota - (max(0.0, 1 - (alpha - 2 * rho) * Ul) / (2 * Ql)); nu = z0 * room
    for _ in range(60):
        mid = math.sqrt(lo * hi)
        T2 = mid * min(nu / Uh, rho / Qh) - 1
        r2 = math.sqrt(Qh) * (D[g] / mid) ** 0.25 * B1 + math.sqrt(mid) * B0 / T2 if T2 >= 1 else 1e9
        if l > r2: hi = mid
        else: lo = mid
    print(f"  g={g} Q {Ql}..{Qh} U {Ul}..{Uh}: lhs {l:.6f} rhs {r:.6f} ratio {l/r:.4f} conds {ok} B0 {B0:.2f} B1 {B1:.2f}  least m ~ {hi:.3g}")
