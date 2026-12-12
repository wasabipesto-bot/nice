"""Every digit's J and K (definitions, early exit), every end-passing ordered pair, classified by family.
Families: F (x in F(m)), G3 (g=3, x^3 = +-9, 3 || m), G4' (g=4, x^3 = +-8..+-32, not F), G9 (g=9, x^3 = +-27),
G8 (g=8, x^3 = +-64); otherwise 'other(g, q, tau)' with the smallest centred |q x^3 mod m| over q <= 4.
Also times the per-base cost.  Usage: alldig.py b1 b2 ..."""
import sys, math, time


def J_fast(c, b, L):
    m = b - 1; inv2 = pow(m * m, -1, b); inv3 = pow(m ** 3, -1, b)
    R2, Q2, R3, Q3 = c * c, m * m, -c ** 3, m ** 3
    seen = set(); v = 0
    while v < L - 1:
        d2 = (R2 * inv2) % b; R2 = (R2 - d2 * Q2) // b
        d3 = (R3 * inv3) % b; R3 = (R3 - d3 * Q3) // b
        if d2 in seen or d3 in seen or d2 == d3: break
        seen.add(d2); seen.add(d3); v += 1
    return v


def K_fast(a, b, L):
    """Largest u <= L-1 with forced digits (square z2+1..u-3, cube z3+1..u-4) distinct; >= 7; early exit."""
    m = b - 1; Q2, Q3 = m * m, m ** 3
    r2, r3 = a * a % Q2, a ** 3 % Q3
    # skip leading zeros
    def gen(r, Q):
        z = 0; first = True
        while True:
            r *= b; d, r = divmod(r, Q)
            if first and d == 0: z += 1; continue
            first = False
            yield d
    g2, g3 = gen(r2, Q2), gen(r3, Q3)
    # need z2, z3: compute separately
    z2 = 0; r = r2
    while True:
        r *= b; d, r = divmod(r, Q2)
        if d: break
        z2 += 1
    z3 = 0; r = r3
    while True:
        r *= b; d, r = divmod(r, Q3)
        if d: break
        z3 += 1
    seen = set(); s_top, c_top = z2, z3; best = 0
    for u in range(1, L):
        ok = True
        while s_top < u - 3:
            s_top += 1; d = next(g2)
            if d in seen: ok = False; break
            seen.add(d)
        if ok:
            while c_top < u - 4:
                c_top += 1; d = next(g3)
                if d in seen: ok = False; break
                seen.add(d)
        if not ok: break
        best = u
    return max(best, 7) if L - 1 >= 7 else best


def fam(x, m):
    g = math.gcd(x * x, m); X = x ** 3
    cen = lambda y: (y % m) - m if (y % m) > m // 2 else (y % m)
    tau = cen(X)
    if m % 4 == 0:
        M = m // 4; N = 2 * M
        if x % 2 == 0 and (x // 2) ** 3 % N in (1, N - 1, 2, N - 2) and 0 < x // 2 < N: return "F"
    if g == 3 and m % 9 and tau in (9, -9): return "G3"
    if g == 4 and tau in (8, -8, 16, -16, 24, -24, 32, -32): return "G4'"
    if g == 9 and tau in (27, -27): return "G9"
    if g == 8 and tau in (64, -64): return "G8"
    q, t = min(((q, cen(q * X)) for q in (1, 2, 3, 4)), key=lambda z: abs(z[1]))
    return "other(g=%d,q=%d,tau=%d)" % (g, q, t)


for b in map(int, sys.argv[1:]):
    t0 = time.time(); m = b - 1; L = -(-b // 5)
    if b % 5 == 1: continue
    J = [0] * b; K = [0] * b
    for x in range(1, b):
        J[x] = J_fast(x, b, L); K[x] = K_fast(x, b, L) if x < m else 7  # a = m: C12 convention (collision at u >= 3)
    J[0] = J_fast(0, b, L)
    tt = time.time() - t0
    topJ = sorted(range(b), key=lambda x: -J[x])[:300]
    pairs = []
    for a in range(1, b):
        need = L - K[a]
        for c in topJ:
            if c != a and J[c] >= need:
                pairs.append((a, c))
    kinds = {}
    for a, c in pairs:
        k = (fam(a, m), fam(c, m)); kinds[k] = kinds.get(k, 0) + 1
    endsJ = max(J[x] for x in range(b) if fam(x, m).startswith("other")) if b > 3 else 0
    endsK = max(K[x] for x in range(1, b) if fam(x, m).startswith("other"))
    print("b=%d: %.1fs for all J,K; end-passing pairs %d by family %s; longest 'other' end J %.4fm, K %.4fm"
          % (b, tt, len(pairs), kinds, endsJ / m, endsK / m), flush=True)
