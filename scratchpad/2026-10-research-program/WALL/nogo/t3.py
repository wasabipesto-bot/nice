"""Theorem 3 tests (standard library only).

Usage: python3 -I t3.py SEED
Tests, for small bases b with I_b nonempty:
 A. additive quadruples in arithmetic progressions of roots: number of distinct pairs {v1,v2} != {v3,v4},
    v1+v2 = v3+v4, whose cube digits at every position j >= p have equal pair sums (prediction: 0 for p <= L-1).
 B. longest progressions of roots on which every cube digit at positions >= p is an affine digit sequence
    floor(A_j + C_j v) mod b (exact rational feasibility test); for each family found of length >= 4 the
    proof's colour classes (digit half x fractional-part half, per position) are checked to be Sidon sets.
 C. the large-step escape for the band [p, p+L) alone (no claim of the theorem; the source says it exists).
"""
import random
import sys
from fractions import Fraction


def ell(x, b):
    n = 0
    while x:
        x //= b
        n += 1
    return n


def root_interval(b):
    # I_b = {n : ell(n^2) + ell(n^3) = b}; the sum is nondecreasing in n
    def f(n):
        return ell(n * n, b) + ell(n * n * n, b)
    lo, hi = 1, 1
    while f(hi) < b:
        hi *= 2
    # first n with f(n) >= b
    a, c = 1, hi
    while a < c:
        m = (a + c) // 2
        if f(m) >= b:
            c = m
        else:
            a = m + 1
    first = a
    if f(first) != b:
        return None
    a, c = first, hi * 2
    while f(c) <= b:
        c *= 2
    while a < c:
        m = (a + c) // 2
        if f(m) > b:
            c = m
        else:
            a = m + 1
    return first, a - 1  # inclusive


def digit(x, j, b):
    return (x // b ** j) % b


def affine_form(f, b):
    """Return (A, C) rationals with f[v] == floor(A + C v) mod b for all v, or None."""
    R = len(f)
    if R <= 1:
        return (Fraction(f[0]) if R else Fraction(0), Fraction(0))
    d0 = (f[1] - f[0]) % b
    for c in {d0, (d0 - 1) % b}:
        g = [f[0]]
        ok = True
        for v in range(1, R):
            dv = (f[v] - f[v - 1]) % b
            if dv == c:
                g.append(g[-1] + c)
            elif dv == (c + 1) % b:
                g.append(g[-1] + c + 1)
            else:
                ok = False
                break
        if not ok:
            continue
        # need C with g(u) - C u < g(v) + 1 - C v for all u, v
        lo = None  # sup of lower bounds (strict)
        hi = None  # inf of upper bounds (strict)
        for u in range(R):
            for v in range(u + 1, R):
                # C (v-u) < g(v) - g(u) + 1  and  C (v-u) > g(v) - g(u) - 1
                up = Fraction(g[v] - g[u] + 1, v - u)
                dn = Fraction(g[v] - g[u] - 1, v - u)
                hi = up if hi is None or up < hi else hi
                lo = dn if lo is None or dn > lo else lo
        if lo < hi:
            C = (lo + hi) / 2
            A = max(Fraction(g[v]) - C * v for v in range(R))
            # verify
            for v in range(R):
                x = A + C * v
                if (x.numerator // x.denominator) % b != f[v]:
                    raise AssertionError("affine verification failed")
            return (A, C)
    return None


def test_A(b, I, L, l3, rng, trials, Rlen):
    out = []
    for p in range(0, L + 1):
        bad_digitwise = 0
        bad_floor = 0
        quads = 0
        for _ in range(trials):
            t = rng.choice([1, 2, 3, b, b ** max(1, L // 2), rng.randrange(1, b ** max(1, L - 1))])
            if (I[1] - I[0]) // t < Rlen:
                t = 1
            a = rng.randrange(I[0], I[1] - t * (Rlen - 1) + 1)
            N = [(a + t * v) ** 3 for v in range(Rlen)]
            hi = [x // b ** p for x in N]
            dg = [[digit(x, j, b) for j in range(p, l3)] for x in N]
            sums = {}
            for v1 in range(Rlen):
                for v2 in range(v1 + 1, Rlen):
                    sums.setdefault(v1 + v2, []).append((v1, v2))
            for S, prs in sums.items():
                for i in range(len(prs)):
                    for k in range(i + 1, len(prs)):
                        (v1, v2), (v3, v4) = prs[i], prs[k]
                        quads += 1
                        if hi[v1] + hi[v2] == hi[v3] + hi[v4]:
                            bad_floor += 1
                        if all(dg[v1][j] + dg[v2][j] == dg[v3][j] + dg[v4][j] for j in range(l3 - p)):
                            bad_digitwise += 1
        out.append((p, quads, bad_digitwise, bad_floor))
    return out


def colour(A, C, fval, v, b):
    x = A + C * v
    fr = x - (x.numerator // x.denominator)
    return (1 if 2 * fval >= b else 0, 1 if 2 * fr >= 1 else 0)


def check_sidon(cols, R):
    classes = {}
    for v in range(R):
        classes.setdefault(cols[v], []).append(v)
    for cl in classes.values():
        seen = {}
        for i in range(len(cl)):
            for k in range(i + 1, len(cl)):
                s = cl[i] + cl[k]
                if s in seen:
                    return False
                seen[s] = 1
    return True


def test_B(b, I, L, l3, p, rng, starts, cap, steps):
    best = (0, None, None)
    hist = {}
    sidon_checked = 0
    sidon_fail = 0
    for t in steps:
        if (I[1] - I[0]) // t < 2:
            continue
        for _ in range(starts):
            a = rng.randrange(I[0], I[1] - t + 1)
            R = 1
            while R < cap and a + t * R <= I[1]:
                R2 = R + 1
                N = [(a + t * v) ** 3 for v in range(R2)]
                ok = True
                for j in range(p, l3):
                    if affine_form([digit(x, j, b) for x in N], b) is None:
                        ok = False
                        break
                if not ok:
                    break
                R = R2
            hist[R] = hist.get(R, 0) + 1
            if R > best[0]:
                best = (R, a, t)
            if R >= 4:
                N = [(a + t * v) ** 3 for v in range(R)]
                cols = [[] for _ in range(R)]
                for j in range(p, l3):
                    f = [digit(x, j, b) for x in N]
                    A, C = affine_form(f, b)
                    for v in range(R):
                        cols[v].append(colour(A, C, f[v], v, b))
                sidon_checked += 1
                if not check_sidon([tuple(c) for c in cols], R):
                    sidon_fail += 1
    return best, hist, sidon_checked, sidon_fail


def test_C(b, I, L, l3, p, rng, starts):
    """Band [p, p+L) alone with t = b^ceil((p+L)/2): how long is the band affine?"""
    s = -(-(p + L) // 2)
    t = b ** s
    width = I[1] - I[0]
    Rmax = width // t
    if Rmax < 3:
        return None
    lens = []
    for _ in range(starts):
        a = rng.randrange(I[0], I[1] - t * (Rmax - 1) + 1) if Rmax > 1 else I[0]
        R = Rmax
        N = [(a + t * v) ** 3 for v in range(R)]
        ok = all(affine_form([digit(x, j, b) for x in N], b) is not None for j in range(p, min(p + L, l3)))
        lens.append((R, ok))
    return t, lens


def main():
    seed = int(sys.argv[1])
    rng = random.Random(seed)
    for b in [10, 12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25]:
        I = root_interval(b)
        if I is None:
            print(f"b={b}: I_b empty")
            continue
        L = ell(I[0], b)
        l3 = ell(I[0] ** 3, b)
        N_all = l3 - (L - 1)
        print(f"b={b} I_b=[{I[0]},{I[1]}] size={I[1]-I[0]+1} L={L} len(n^3)={l3}")
        # Theorem 3 bound with the source's 8 colours and with 4 colours, p = L-1
        for cols in (8, 4):
            K = cols ** N_all
            print(f"  bound p=L-1, {cols} colours/digit: R <= 4K^2+K = {4*K*K+K:.3e} (|I_b| = {I[1]-I[0]+1})")
        for (p, quads, bd, bf) in test_A(b, I, L, l3, rng, 40, 12):
            print(f"  A p={p}{' (beyond L-1)' if p > L-1 else ''}: quadruples={quads} digitwise-equal={bd} floor-equal={bf}")
        steps = [1, 2, 3, 7, b - 1, b, b + 1] + [b ** s for s in range(2, L)] + [rng.randrange(2, b ** (L - 1)) for _ in range(4)]
        for p in sorted({L - 1, max(0, L // 2), 0}):
            best, hist, sc, sf = test_B(b, I, L, l3, p, rng, 150, 60, steps)
            print(f"  B p={p}: longest all-affine progression R={best[0]} (a={best[1]}, t={best[2]}); "
                  f"length histogram={dict(sorted(hist.items()))}; colour classes checked={sc} non-Sidon={sf}")
        for p in sorted({1, max(1, L // 2)}):
            r = test_C(b, I, L, l3, p, rng, 20)
            if r is None:
                print(f"  C p={p}: progression too short in I_b")
            else:
                t, lens = r
                print(f"  C p={p}: t=b^{ell(t, b)-1}, R={lens[0][0]}, band affine in {sum(o for _, o in lens)}/{len(lens)} starts")
        sys.stdout.flush()


if __name__ == "__main__":
    main()
