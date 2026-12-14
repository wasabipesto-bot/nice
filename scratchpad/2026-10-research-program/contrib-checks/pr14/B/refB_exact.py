"""Referee B, PR 14: exact tests of the gap model (2), projection identity (5), top coefficient (3),
the coefficient lemmas of sections 3-4, the background marginal on real digits, and the section 6 example.
Own code, standard library only. Usage: python3 -I refB_exact.py PART [args]"""
import sys, random, math, cmath
from fractions import Fraction as Fr
from math import gcd, comb

def digits(n, b):
    out = []
    while n:
        out.append(n % b); n //= b
    return out  # low first

def build(b, rng, k, zero_frac=0.2):
    """random word of length L=ceil(b/5) with k long constant intervals and short arbitrary gaps
    (prefix, between, suffix).  Returns word high-first, list of (start,len,digit) of intervals."""
    m = b - 1; L = -(-b // 5)
    gaps = [rng.randint(0, max(1, L // 25)) for _ in range(k + 1)]
    if rng.random() < 0.3: gaps[0] = 0
    if rng.random() < 0.3: gaps[-1] = 0
    rest = L - sum(gaps)
    cuts = sorted(rng.sample(range(1, rest), k - 1)) if k > 1 else []
    lens = [y - x for x, y in zip([0] + cuts, cuts + [rest])]
    word, ivs = [], []
    prev = None
    for j in range(k):
        word += [rng.randrange(b) for _ in range(gaps[j])]
        r = rng.random()
        if r < zero_frac: x = 0
        elif r < 0.35 and prev is not None: x = prev
        else: x = rng.randrange(b)
        if len(word) == 0 and x == 0: x = rng.randrange(1, b)
        ivs.append((len(word), lens[j], x)); prev = x
        word += [x] * lens[j]
    word += [rng.randrange(b) for _ in range(gaps[k])]
    if word[0] == 0: word[0] = rng.randrange(1, b)
    return word, ivs

def changes(word):
    L = len(word); a = [0] + word + [0]
    return {L - j: a[j + 1] - a[j] for j in range(L + 1)}  # exponent -> change (incl. zeros)

def power_terms(ch, p):
    Z = {0: 0}
    Z = {e: c for e, c in ch.items()}
    for _ in range(p - 1):
        nz = {}
        for e1, c1 in Z.items():
            for e2, c2 in ch.items():
                if c2 == 0 or c1 == 0: continue
                nz[e1 + e2] = nz.get(e1 + e2, 0) + c1 * c2
        Z = nz
    return Z  # potential exponents (zeros retained)

def potential_exponents(word, ivs, p):
    """index sets: exponents of changes not strictly inside a selected interval; p-fold sums"""
    L = len(word)
    inside = set()
    for s, l, x in ivs:
        for j in range(s + 1, s + l):  # changes a_{j+1}-a_j with j strictly inside, high-end j=s+1..s+l-1
            inside.add(L - j)
    E1 = sorted(set(range(L + 1)) - inside)
    S = set(E1)
    for _ in range(p - 1):
        S = {e + f for e in S for f in E1}
    return S

def gaps_of(S, top, p):
    """maximal runs of positions i in [0,top) with no potential exponent at i; trimmed by 2p+1 at low end"""
    out = []; i = 0
    Ss = sorted(S)
    for e1, e2 in zip(Ss, Ss[1:]):
        lo, hi = e1 + 2 * p + 2, e2 - 1  # positions e1+1.. e2-1 ; drop first 2p+1 above e1
        if hi >= lo: out.append((lo, hi))
    return out

def part_model(seed, nwords):
    rng = random.Random(seed)
    tot = mism = mism_nonzero = top_ok = top_n = proj = 0
    bases = [97, 131, 210, 331, 512, 721, 1009]
    for w in range(nwords):
        b = rng.choice(bases); m = b - 1
        k = rng.randint(1, 4)
        word, ivs = build(b, rng, k)
        n = 0
        for d in word: n = n * b + d
        L = len(word)
        ch = changes(word)
        assert sum(c * b ** e for e, c in ch.items()) == m * n
        for p in (2, 3):
            Z = power_terms(ch, p)
            assert sum(c * b ** e for e, c in Z.items()) == (m * n) ** p
            S = potential_exponents(word, ivs, p)
            assert all(c == 0 for e, c in Z.items() if e not in S)
            dig = digits(n ** p, b); dig += [0] * (p * L + 5 - len(dig))
            Mp = m ** p
            # top gap coefficient (3): first selected interval
            s0, l0, x0 = ivs[0]
            for (lo, hi) in gaps_of(S, p * L, p):
                X = sum(c for e, c in Z.items() if e > hi)
                W = sum(e * c for e, c in Z.items() if e > hi)
                if hi == p * L - p * s0 - 1:
                    top_n += 1; top_ok += (X == x0 ** p)
                for i in range(lo, hi + 1):
                    P = sum(c * comb(e - i - 1, 2) for e, c in Z.items() if e > i)
                    if p == 2: N = X + m * (W - (i + 1) * X)
                    else: N = P * m * m + (W - (i + 1) * X) * m + X
                    Nd = sum(c * pow(1 + m, e - i - 1, Mp) for e, c in Z.items() if e > i)
                    assert (N - Nd) % Mp == 0
                    ph = N % Mp
                    d = (m + 1) * ph // Mp
                    tot += 1
                    if d != dig[i]:
                        mism += 1
                        if ph != 0: mism_nonzero += 1
                    # projection identity (5) for p=3 at several R
                    if p == 3:
                        F = Fr(N, m * m)
                        Y = F / m - (F / m).__floor__()
                        assert d == (F + Y).__floor__() - m * (F / m).__floor__()
                        assert abs(Fr(d, m) - Y) <= Fr(1, m)
                        for R in (1, 2, 5, 7, 12):
                            w = F - R * (F / R).__floor__()
                            ell = (F / m).__floor__() % R
                            assert d % R == ((w + Y).__floor__() - m * ell) % R
                        proj += 1
    print(f"model positions {tot}, mismatches {mism}, of which at nonzero phase {mism_nonzero}; "
          f"top gaps {top_n}, X==x^p in {top_ok}; projection checks {proj}")

def part_lemmas():
    # gcd(x^3,m) | gcd(x^2,m)^2
    bad = 0
    for m in range(1, 401):
        for x in range(0, m + 1):
            if (gcd(x * x, m) ** 2) % gcd(x ** 3, m): bad += 1
    print("gcd(x^3,m) | gcd(x^2,m)^2 failures for m<=400:", bad)
    # binomial facts: P(i+2R)-P(i) = 0 mod R; second difference at stride T is T^2 X; separations (6)
    rng = random.Random(5); badP = bad2 = 0
    for _ in range(3000):
        terms = [(rng.randint(-40, 400), rng.randint(-50, 50)) for _ in range(rng.randint(1, 5))]
        X = sum(c for _, c in terms)
        R = rng.randint(1, 13); T = 2 * R * rng.randint(1, 3); i = rng.randint(-50, 50)
        P = lambda i: sum(c * comb2(e - i - 1) for e, c in terms)
        if (P(i + 2 * R) - P(i)) % R: badP += 1
        if P(i + 2 * T) - 2 * P(i + T) + P(i) != T * T * X: bad2 += 1
    print("P(i+2R)-P(i) not div by R:", badP, "; second difference != T^2 X:", bad2)
    bad6 = 0
    for m in range(2, 301):
        for X in range(0, m):
            g = gcd(X, m); q = m // g
            for j in range(1, q):
                for jj in (j, -j):
                    r = (jj * X) % m
                    if min(r, m - r) < g or r == 0: bad6 += 1
    print("separation (6) failures (|j|<q) m<=300:", bad6)
    # linear cube classes: m | qX => Delta_q F3 integral, Delta_q^2 F3 = q^2 X = 0 mod m
    badL = 0
    for _ in range(2000):
        m = rng.randint(6, 400); q = rng.choice([d for d in range(1, 13) if True])
        X0 = rng.randint(0, 10 * q) * m // q if False else (m // gcd(m, q)) * rng.randint(-5, 5)
        if (q * X0) % m: continue
        terms = [(rng.randint(30, 300), rng.randint(-50, 50)) for _ in range(3)]
        s = sum(c for _, c in terms); terms.append((rng.randint(30, 300), X0 - s))
        W = sum(e * c for e, c in terms)
        F = lambda i: Fr(sum(c * comb2(e - i - 1) for e, c in terms)) + Fr(W - (i + 1) * X0, m) + Fr(X0, m * m)
        i = rng.randint(0, 20)
        d1 = F(i + q) - F(i)
        d2 = F(i + 2 * q) - 2 * F(i + q) + F(i)
        if d1.denominator != 1 or d2 % m != 0: badL += 1
    print("linear-class failures:", badL)

def comb2(n):
    return n * (n - 1) // 2  # valid for negative n too (binomial polynomial)

def zhist(ds, m, R, nb):
    h = [0] * (R * nb)
    for d in ds:
        r = d % R
        if r == 0: r = R
        z = r - d / m
        h[min(R * nb - 1, max(0, int(z * nb)))] += 1
    return h

def tv(h):
    s = sum(h); u = 1 / len(h)
    return 0.5 * sum(abs(x / s - u) for x in h)

def cube_gaps_two_runs(b, a, c, u):
    """two-run word [a]^u [c]^v of length L; return list of (lo,hi,X) cube gaps and the cube digits"""
    m = b - 1; L = -(-b // 5); v = L - u
    word = [a] * u + [c] * v
    n = 0
    for d in word: n = n * b + d
    ivs = [(0, u, a), (u, v, c)]
    ch = changes(word)
    Z = power_terms(ch, 3)
    S = potential_exponents(word, ivs, 3)
    dig = digits(n ** 3, b); dig += [0] * (3 * L + 5 - len(dig))
    out = []
    for lo, hi in gaps_of(S, 3 * L, 3):
        X = sum(cc for e, cc in Z.items() if e > hi)
        out.append((lo, hi, X, dig[lo:hi + 1]))
    return out

def part_background():
    """real cube digits on two-run words: gaps whose X has gcd g and order q both large (background),
    versus bounded-gcd gaps; TV distance of the z-histogram (R=7, 4 bins per unit) from uniform."""
    R = 7; nb = 4
    for q in (12, 24, 48, 96, 192, 384):
        m = q * (q + 1); b = m + 1; L = -(-b // 5)
        # c=1, 3a-2 = (q+1)*k  -> X1 = c^2(3a-2c) has gcd >= q+1
        best = None
        for kk in range(1, 40):
            if ((q + 1) * kk + 2) % 3: continue
            a = ((q + 1) * kk + 2) // 3
            if not (1 <= a < b) or gcd(kk, q) > 1: continue
            best = a; break
        a, c = best, 1
        u = L // 2
        rows = []
        for lo, hi, X, ds in cube_gaps_two_runs(b, a, c, u):
            if hi - lo < L // 10: continue
            g = gcd(X, m); qq = m // g
            ds2 = [d for d in ds if 0 < d < m]
            rows.append((lo, hi, X % m, g, qq, round(tv(zhist(ds2, m, R, nb)), 4)))
        print(f"q={q} m={m} a={a} c={c}: (lo,hi,X mod m,g,order,TV)", rows)
    # baseline: TV of a uniform random sample of the same size (sampling noise scale)
    rng = random.Random(1)
    for N in (100, 1000, 10000):
        m = 10 ** 6
        print("noise TV, N=", N, round(tv(zhist([rng.randrange(1, m) for _ in range(N)], m, R, nb)), 4))

def part_sec6():
    for q in (16, 64, 256, 1024):
        m = q * (q + 1); X = q + 1; t = q - 1
        assert gcd(t, m) == 1 and gcd(X, m) == q + 1
        N = m // 5; acc = 0j; maxerr = 0
        Mp = m ** 3
        for i in range(N):
            P = X * comb2(-i - 1)
            Nn = P * m * m + (0 - (i + 1) * X) * m + X  # F*m^2 with W=0
            ph = Nn % Mp
            d = (m + 1) * ph // Mp
            A1 = ((1 + t) * d % m) * m * m
            A2 = (1 + t) * ph % Mp
            e = abs(A1 - A2); e = min(e, Mp - e)
            if e > maxerr: maxerr = e
            acc += cmath.exp(2j * math.pi * A1 / Mp)
        lim = 5 * (1 - cmath.exp(-2j * math.pi / 5)) / (2j * math.pi)
        # exact limit of mean of e(-(i+1)/m), i<m/5: 5*int_0^{1/5} e(-x)dx
        lim2 = 5 * (cmath.exp(-2j * math.pi / 5) - 1) / (-2j * math.pi)
        print(f"q={q}: |mean e((1+t)d/m)| = {abs(acc / N):.5f} (limit {abs(lim2):.5f}); "
              f"max phase err {maxerr / Mp:.3e} <= q/m={q / m:.3e}: {maxerr * m <= q * Mp}")

if __name__ == '__main__':
    part = sys.argv[1]
    if part == 'model': part_model(int(sys.argv[2]), int(sys.argv[3]))
    elif part == 'lemmas': part_lemmas()
    elif part == 'background': part_background()
    elif part == 'sec6': part_sec6()
