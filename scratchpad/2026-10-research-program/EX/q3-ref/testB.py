"""Referee test of Theorem B of EX/Q-SQUARES.md as explicit inequalities at small bases.
For each case: the exact left side |sum_{n in N} prod_{j<P} g_j(d_j(n^2))|; the Step 2 bound
sum_h |G^(h)| sum_r min(M', 1/(2||2 h q0 r / Q||)); the Step 4 identity sum_{b^v|h}|G^(h)| = prod_top mu * l1(G_low);
the Step 5 bound l1(G) <= prod Lambda; and the full right side of Theorem B (Lambda by a 2000-point theta grid,
which can only underestimate Lambda, so 'holds' against it implies 'holds' against the true right side).
Factors: S positions flat e(d^2/b); other positions < P random unimodular, then improved by coordinate ascent of the
left side (adversarial). usage: python3 testB.py"""
import cmath, math, random

def e(x): return cmath.exp(2j * math.pi * x)

def digits(m, b, W):
    out = []
    for _ in range(W):
        out.append(m % b); m //= b
    return out

def ghat(phi, b, x):
    return sum(phi[d] * e(-d * x) for d in range(b)) / b

def Lam(phi, b, grid=400):
    best = 0.0
    for t in range(grid):
        th = t / grid
        best = max(best, sum(abs(ghat(phi, b, (a + th) / b)) for a in range(b)))
    return best

def case(b, L, k, P, q0, a, S, seed, ascent=True):
    rng = random.Random(seed)
    lo, hi = b ** (L - 1), b ** L
    ns = [n for n in range(lo, hi) if n % q0 == a % q0]
    T = len(ns)
    D = [digits(n * n, b, P) for n in ns]
    g = []
    for j in range(P):
        if j in S: g.append([e(d * d / b) for d in range(b)])
        else: g.append([e(rng.random()) for d in range(b)])
    free = [j for j in range(P) if j not in S]
    def total(g):
        s = 0
        for dg in D:
            p = 1
            for j in range(P): p *= g[j][dg[j]]
            s += p
        return s
    if ascent:
        for sweep in range(15):
            for j in free:
                C = [0j] * b
                for dg in D:
                    p = 1
                    for i in range(P):
                        if i != j: p *= g[i][dg[i]]
                    C[dg[j]] += p
                g[j] = [ (C[d].conjugate() / abs(C[d])) if abs(C[d]) > 1e-300 else g[j][d] for d in range(b)]
    lhs = abs(total(g))
    m = P - k; Q = b ** m
    G = [1] * Q
    for y in range(Q):
        dy = digits(y, b, m); p = 1
        for i in range(m): p *= g[k + i][dy[i]]
        G[y] = p
    Gh = [sum(G[y] * e(-h * y / Q) for y in range(Q)) / Q for h in range(Q)]
    Mp = math.ceil((hi - lo) / (q0 * b ** k))
    def near(x):
        x = x - math.floor(x); return min(x, 1 - x)
    inner = []
    for h in range(Q):
        s = 0.0
        for r in range(b ** k):
            z = near(2 * h * q0 * r / Q)
            s += Mp if z < 1e-12 else min(Mp, 1 / (2 * z))
        inner.append(s)
    step2 = sum(abs(Gh[h]) * inner[h] for h in range(Q))
    mu = [abs(sum(g[j])) / b for j in range(P)]
    lam = [Lam(g[j], b) for j in range(P)]
    # Step 4 identity and Step 5 bound
    worst4 = 0.0; ok5 = True
    for v in range(m + 1):
        lhs4 = sum(abs(Gh[h]) for h in range(0, Q, b ** v))
        Ql = b ** (m - v)
        Gl = []
        for y in range(Ql):
            dy = digits(y, b, m - v); p = 1
            for i in range(m - v): p *= g[k + i][dy[i]]
            Gl.append(p)
        l1low = sum(abs(sum(Gl[y] * e(-h * y / Ql) for y in range(Ql)) / Ql) for h in range(Ql))
        rhs4 = math.prod(mu[P - v:P]) * l1low
        worst4 = max(worst4, abs(lhs4 - rhs4))
        if l1low > math.prod(lam[k:P - v]) * (1 + 1e-9): ok5 = False
    rhsB = (hi - lo) / q0 + b ** k
    rhsB *= 2 * b * sum(b ** (v - m) * math.prod(mu[P - v:P]) * math.prod(lam[k:P - v]) for v in range(m + 1))
    rhsB += b ** k * (1 + m * math.log(b)) * math.prod(lam[k:P])
    print(f"b={b} L={L} k={k} P={P} q0={q0} a={a} S={sorted(S)} T={T}: |sum|={lhs:.4f}  step2={step2:.4f} "
          f"[{'ok' if lhs <= step2 * (1 + 1e-9) else 'VIOLATED'}]  thmB_rhs(grid)={rhsB:.1f} "
          f"[{'ok' if lhs <= rhsB else 'VIOLATED'}]  trivial T={T}  step4 max dev={worst4:.2e}  step5 {'ok' if ok5 else 'VIOLATED'}")

for args in [
    (3, 7, 4, 7, 1, 0, {5, 6}, 1), (3, 7, 4, 8, 2, 1, {5, 6, 7}, 2), (3, 7, 5, 9, 1, 0, {6, 7, 8}, 3),
    (5, 5, 3, 5, 1, 0, {3, 4}, 4), (5, 5, 3, 6, 4, 3, {4, 5}, 5), (5, 5, 4, 7, 2, 1, {5, 6}, 6),
    (7, 4, 2, 4, 1, 0, {3}, 7), (7, 4, 3, 5, 6, 5, {3, 4}, 8), (4, 6, 3, 6, 3, 2, {4, 5}, 9),
]:
    case(*args)
print("done")
