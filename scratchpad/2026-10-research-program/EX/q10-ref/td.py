"""Referee checks for Q-CUBES-TWOSIDED.md (independent code, pure Python).

Modes:
  explore            exploration identity of section 1.3 (random instances, fixed and adaptive rules)
  bottom b mu ell    |D| for the same flat quadratic phase at window digit 0 of all four corners, all else 1,
                     every (r, s) with 1 <= r, |s| <= 2 (the report's counterexample without condition W0)
  step3 b h seed     Step 3 of Theorem D: E_a |K_xi(a)|^2 versus max|A1^|^2 prod E|A_c|^2 for a flat quadratic
                     block A1 and random A2..A4 (all xi)
  chain b mu ell varpi h r s n0 X seed restarts sweeps
                     Theorem D: |D| (with the optimal weight w = conj phase, so |D| = E_n |inner(n)|) against
                     4(2 + ln H) Gamma^(1/2) max|A1^|, corner-1 block = e(d^2/b) on window digits varpi..varpi+h-1,
                     every other digit function of every corner free (independent corners), coordinate ascent.
D is computed by brute force over V mod b^ell, straight from the definition.
"""
import sys, cmath, math, random, itertools

def e(x):
    return cmath.exp(2j * math.pi * x)

def digits(x, b, k):
    out = []
    for _ in range(k):
        out.append(x % b); x //= b
    return out

# ---------------------------------------------------------------- exploration identity
def explore():
    rng = random.Random(7)
    worst = 0.0; nleaf_ok = True
    for inst in range(30):
        P = 7
        s = [complex(rng.gauss(0, 1), rng.gauss(0, 1)) for _ in range(P)]
        r = [complex(rng.gauss(0, 1), rng.gauss(0, 1)) for _ in range(P)]
        v = [s[i] + r[i] for i in range(P)]
        for m in range(1, 5):
            for adaptive in (False, True):
                order = list(range(P)); rng.shuffle(order)
                def nu(path):
                    used = {i for i, _ in path}
                    free = [i for i in order if i not in used]
                    if not adaptive:
                        return free[0]
                    h = hash(tuple(path)) % len(free)
                    return free[h]
                # grow the tree
                total = 0j; exhausted = 0j
                stack = [[]]
                while stack:
                    path = stack.pop()
                    nr = sum(1 for _, c in path if c == 'r')
                    if nr == m:
                        P_l = {i for i, _ in path}; J = {i for i, c in path if c == 'r'}
                        g = 1
                        for i in range(P):
                            g *= r[i] if i in J else (s[i] if i in P_l else v[i])
                        total += g; continue
                    if len(path) == P:
                        g = 1
                        for i, c in path:
                            g *= r[i] if c == 'r' else s[i]
                        exhausted += g; continue
                    i = nu(path)
                    stack.append(path + [(i, 's')]); stack.append(path + [(i, 'r')])
                lhs = 1
                for x in v: lhs *= x
                sparse = 0j
                for k in range(m):
                    for I in itertools.combinations(range(P), k):
                        t = 1
                        for i in range(P):
                            t *= r[i] if i in I else s[i]
                        sparse += t
                if abs(exhausted - sparse) > 1e-9 * (1 + abs(sparse)): nleaf_ok = False
                err = abs(lhs - (sparse + total)) / abs(lhs)
                worst = max(worst, err)
    print("explore: 30 instances x m=1..4 x {fixed, adaptive}: worst relative error %.3e; exhausted leaves = sparse part: %s" % (worst, nleaf_ok))

# ---------------------------------------------------------------- common translate, brute force
def Dvalue(b, mu, ell, hs, ns, F, w=None):
    """F[c][i][d], c = 0..3 (corners 0, r, u, r+u), i window digit. Returns list of inner(n) = E_V prod_c F_c^(c)."""
    M = b ** (ell - mu); Bl = b ** ell; k = ell - mu
    res = []
    for n in ns:
        acc = 0j
        for V in range(Bl):
            p = 1
            for c in range(4):
                x = (((n + hs[c]) ** 3 + V) % Bl) // (b ** mu) % M
                dg = digits(x, b, k)
                f = 1
                for i in range(k):
                    f *= F[c][i][dg[i]]
                if c in (1, 2): f = f.conjugate()
                p *= f
            acc += p
        res.append(acc / Bl)
    return res

def bottom(b, mu, ell):
    k = ell - mu
    q = [e((d * d % b) / b) for d in range(b)]
    one = [1] * b
    Fc = [q] + [one] * (k - 1)
    F = [Fc] * 4
    out = []
    for r in (1, 2):
        for s in (-2, -1, 1, 2):
            u = s * b ** mu; hs = (0, r, u, r + u)
            lo = max(b ** 3, *(b ** 3 - h for h in hs)); ns = list(range(lo, lo + 12))
            inn = Dvalue(b, mu, ell, hs, ns, F)
            D = sum(inn) / len(inn)
            out.append((r, s, abs(D)))
    print("bottom b=%d mu=%d ell=%d (block = window digit 0, h=1, same flat phase at all corners, all else 1, w=1):" % (b, mu, ell))
    print("   " + "  ".join("(r=%d,s=%+d) |D|=%.12f" % t for t in out))

def step3(b, h, seed):
    rng = random.Random(seed); H = b ** h
    A1 = []
    for t in range(H):
        dg = digits(t, b, h); v = 1
        for d in dg: v *= e((d * d % b) / b)
        A1.append(v)
    A = [A1] + [[e(rng.random()) for _ in range(H)] for _ in range(3)]
    A1hat = [sum(A1[t] * e(-xi * t / H) for t in range(H)) / H for xi in range(H)]
    mx = max(abs(x) for x in A1hat)
    worst = 0; eq = 0
    for xi in range(H):
        tot = 0
        for a2 in range(H):
            for a3 in range(H):
                for a4 in range(H):
                    K = sum(e(xi * t / H) * A[0][t] * A[1][(t + a2) % H].conjugate() * A[2][(t + a3) % H].conjugate() * A[3][(t + a4) % H]
                            for t in range(H)) / H
                    tot += abs(K) ** 2
        tot /= H ** 3
        ratio = tot / mx ** 2
        worst = max(worst, ratio)
    print("step3 b=%d h=%d H=%d: max|A1^| = %.6f (b^(-h/2) = %.6f); worst E_a|K|^2 / max|A1^|^2 over xi = %.12f" % (b, h, H, mx, b ** (-h / 2), worst))

def gamma(b, mu, varpi, h, hs, ns):
    H = b ** h; B = b ** (mu + varpi); cnt = {}
    tot = 0
    for n in ns:
        E = [(n + hc) ** 3 - n ** 3 for hc in hs]
        for z in range(B):
            a = tuple(((z + E[c]) // B) % H for c in (1, 2, 3))
            cnt[a] = cnt.get(a, 0) + 1; tot += 1
    return H ** 3 * sum((v / tot) ** 2 for v in cnt.values())

def chain(b, mu, ell, varpi, h, r, s, n0, X, seed, restarts, sweeps):
    rng = random.Random(seed); k = ell - mu; H = b ** h
    u = s * b ** mu; hs = (0, r, u, r + u); ns = list(range(n0, n0 + X))
    M = b ** k; Bl = b ** ell
    # precompute digits
    dig = {}
    for n in ns:
        for V in range(Bl):
            dig[(n, V)] = [digits((((n + hs[c]) ** 3 + V) % Bl) // (b ** mu) % M, b, k) for c in range(4)]
    flat = [e((d * d % b) / b) for d in range(b)]
    fixed = {(0, i) for i in range(varpi, varpi + h)}
    G = gamma(b, mu, varpi, h, hs, ns)
    A1 = []
    for t in range(H):
        v = 1
        for d in digits(t, b, h): v *= flat[d]
        A1.append(v)
    mx = max(abs(sum(A1[t] * e(-xi * t / H) for t in range(H)) / H) for xi in range(H))
    bound = 4 * (2 + math.log(H)) * math.sqrt(G) * mx
    def inner_all(F):
        res = []
        for n in ns:
            acc = 0j
            for V in range(Bl):
                p = 1; dg = dig[(n, V)]
                for c in range(4):
                    f = 1; dd = dg[c]
                    for i in range(k): f *= F[c][i][dd[i]]
                    p *= f.conjugate() if c in (1, 2) else f
                acc += p
            res.append(acc / Bl)
        return res
    best = 0
    for rr in range(restarts):
        F = [[[1 if rr == 0 else e(rng.random()) for d in range(b)] for i in range(k)] for c in range(4)]
        for i in range(varpi, varpi + h): F[0][i] = list(flat)
        for sw in range(sweeps):
            for c in range(4):
                for i in range(k):
                    if (c, i) in fixed: continue
                    for d in range(b):
                        F[c][i][d] = 0; z0 = inner_all(F)
                        F[c][i][d] = 1; z1 = inner_all(F)
                        al = [z1[j] - z0[j] for j in range(len(ns))]
                        bestv, bestx = -1, 1
                        for g in range(72):
                            x = e(g / 72); y = x.conjugate() if c in (1, 2) else x
                            val = sum(abs(al[j] * y + z0[j]) for j in range(len(ns))) / len(ns)
                            if val > bestv: bestv, bestx = val, x
                        F[c][i][d] = bestx
        val = sum(abs(z) for z in inner_all(F)) / len(ns)
        best = max(best, val)
    print("chain b=%d mu=%d ell=%d varpi=%d h=%d r=%d s=%d X=%d: Gamma=%.4f max|A1^|=%.4f bound=%.4f  best |D|=%.6f  |D|/max|A1^|=%.4f  |D|/bound=%.4f"
          % (b, mu, ell, varpi, h, r, s, X, G, mx, bound, best, best / mx, best / bound))

if __name__ == "__main__":
    m = sys.argv[1]
    a = [int(x) for x in sys.argv[2:]]
    if m == "explore": explore()
    elif m == "bottom": bottom(*a)
    elif m == "step3": step3(*a)
    elif m == "chain": chain(*a)
