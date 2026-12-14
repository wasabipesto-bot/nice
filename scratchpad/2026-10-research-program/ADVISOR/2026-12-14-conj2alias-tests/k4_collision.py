#!/usr/bin/env python3
"""k4_collision.py: exact checks of the advisor's turn-1 lemma (planted cube collision), steps 1-3.

Part A (steps 1-2). n = a b^m + Y b^j + X b^i + b^p + 1 with j = i + 2p (family 1) and the same with the marker at p'
(family 2). Search small exponents (base 10) such that, in family 1, the only coincidence of distinct monomial
exponents of n^2 and n^3 is X*(b^p)^2 with Y*1^2 in the cube, family 2 has none, and all distinct exponents are at
least w apart; then check for every k-digit X, Y the histogram identity (nonzero digits, i.e. h(0) = 1)
  hist(n1^2) + hist(n1^3) - hist(n2^2) - hist(n2^3) = hist(3X + 3Y) - hist(3X) - hist(3Y),
which is the advisor's quotient formula for every digit-multiplicative character at once.
Part B (step 3 and section 2). K[u][v] = H(u + v), 0 <= u, v < b^k, H(z) = prod h(digit) with h = +-1 (h(0) = 1):
exact rank modulo 2^31 - 1 against the number of roots z of z^B = 1/h(1) with prod_l P(z^(b^l)) != 0 (numerical),
and against the lower bound (b-1) b^(k-2) + 1; and the exceptional h(d) = (-1)^d at odd b (rank 1 predicted)."""
import cmath, itertools, random

def digits(m, b):
    d = []
    while m: d.append(m % b); m //= b
    return d

def hist(m, b):
    c = [0] * b
    for d in digits(m, b): c[d] += 1
    c[0] = 0
    return c

def monos(E, deg):
    out = {}
    for combo in itertools.combinations_with_replacement(range(len(E)), deg):
        out.setdefault(sum(E[t] for t in combo), []).append(combo)
    return out

def ok_family(E, w, want_collision):
    # E = exponents of (a, Y, X, marker, 1); want_collision: the only coincidence is (X, marker, marker) ~ (Y, 1, 1)
    for deg in (2, 3):
        M = monos(E, deg)
        for e, lst in M.items():
            if len(lst) > 1:
                if deg == 3 and want_collision and sorted(lst) == sorted([(1, 4, 4), (2, 3, 3)]): continue
                return False
        ex = sorted(M)
        if any(ex[t + 1] - ex[t] < w for t in range(len(ex) - 1)): return False
    return True

def part_a(b=10, k=1, w=5):
    found = None; rng = random.Random(7)
    for trial in range(200000):  # random placements (a small exhaustive grid found none)
        p, i, pp = rng.randrange(w, 300), rng.randrange(w, 300), rng.randrange(w, 300)
        j = i + 2 * p; m = j + rng.randrange(w, 300)
        if pp == p or not (i < j): continue
        E1 = (m, j, i, p, 0); E2 = (m, j, i, pp, 0)
        if ok_family(E1, w, True) and ok_family(E2, w, False):
            found = (m, j, i, p, pp); break
    if not found:
        print("part A: no placement found"); return
    m, j, i, p, pp = found
    print(f"part A: base {b}, k={k}, spacing w={w}: m={m} j={j} i={i} p={p} p'={pp} (n has {m+1} digits)")
    bad = 0; tot = 0
    for a in (1, 7):
        for X in range(b ** k):
            for Y in range(b ** k):
                n1 = a * b ** m + Y * b ** j + X * b ** i + b ** p + 1
                n2 = a * b ** m + Y * b ** j + X * b ** i + b ** pp + 1
                lhs = [s1 + t1 - s2 - t2 for s1, t1, s2, t2 in zip(hist(n1 ** 2, b), hist(n1 ** 3, b), hist(n2 ** 2, b), hist(n2 ** 3, b))]
                rhs = [u - v - z for u, v, z in zip(hist(3 * X + 3 * Y, b), hist(3 * X, b), hist(3 * Y, b))]
                tot += 1; bad += lhs != rhs
    print(f"part A: identity checked on {tot} (a, X, Y), mismatches {bad}")

PR = 2147483647
def rank_mod(M):
    M = [[v % PR for v in r] for r in M]; rk = 0; n = len(M[0])
    for c in range(n):
        piv = next((r for r in range(rk, len(M)) if M[r][c]), None)
        if piv is None: continue
        M[rk], M[piv] = M[piv], M[rk]; inv = pow(M[rk][c], PR - 2, PR)
        for r in range(rk + 1, len(M)):
            if M[r][c]:
                f = M[r][c] * inv % PR; M[r] = [(x - f * y) % PR for x, y in zip(M[r], M[rk])]
        rk += 1
    return rk

def part_b(b, k, h):
    B = b ** k
    H = [1] * (2 * B)
    for z in range(2 * B):
        v = 1
        for d in digits(z, b): v *= h[d]
        H[z] = v
    K = [[H[u + v] for v in range(B)] for u in range(B)]
    rk = rank_mod(K)
    lam = h[1]
    nonzero = 0
    for t in range(B):
        z = cmath.exp(1j * (cmath.phase(1 / lam) + 2 * cmath.pi * t) / B)
        g = 1
        for l in range(k):
            zz = z ** (b ** l); g *= sum(h[d] * zz ** d for d in range(b))
        nonzero += abs(g) > 1e-7
    bound = (b - 1) * b ** (k - 2) + 1
    return rk, nonzero, bound

if __name__ == "__main__":
    import sys
    part_a()
    if len(sys.argv) > 1: sys.exit()
    rng = random.Random(1214)
    for b, k in ((10, 2), (11, 2), (12, 2), (7, 3)):
        for trial in range(3):
            h = [1] + [rng.choice((-1, 1)) for _ in range(b - 1)]
            rk, nz, bd = part_b(b, k, h)
            print(f"part B: b={b} k={k} B={b**k} random +-1 h: rank {rk}, roots with G != 0: {nz}, lemma bound {bd}")
        if b % 2:
            rk, nz, bd = part_b(b, k, [(-1) ** d for d in range(b)])
            print(f"part B: b={b} k={k} exceptional h(d)=(-1)^d: rank {rk}, roots with G != 0: {nz}")
