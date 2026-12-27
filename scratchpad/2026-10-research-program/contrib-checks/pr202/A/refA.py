"""Referee A, pull request 202: exact checks written from the mathematics (no contributed code)."""
from fractions import Fraction as Fr
from math import gcd
import sys

def factor(n):
    out = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out

def primes_below(x):
    s = bytearray([1]) * x
    s[0:2] = b"\x00\x00"
    for i in range(2, int(x ** 0.5) + 1):
        if s[i]:
            s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(x) if s[i]]

# (a) the guard: G = floor(3*eta*floor((b+3)/5)), w <= floor(G/2), a = G - w; claim 4a >= eta*b once eta*b >= 20.
def guard_check():
    etas = [Fr(1, 20), Fr(1, 21), Fr(2, 43), Fr(1, 137), Fr(7, 151), Fr(1, 1000)]
    n = 0; worst = None
    for eta in etas:
        b0 = -(-20 // eta) if isinstance(eta, int) else int(-(-Fr(20) // eta))
        for b in range(b0, b0 + 20000):
            assert eta * b >= 20
            L = (b + 3) // 5
            G = int(3 * eta * L)  # floor, eta*L > 0
            # the displayed chain: G > 3 eta L - 1 >= 3 eta (b-2)/5 - 1 >= eta b / 2
            assert G > 3 * eta * L - 1 and 3 * eta * L - 1 >= 3 * eta * Fr(b - 2, 5) - 1 >= eta * b / 2
            for w in range(G // 2 + 1):
                a = G - w
                assert 4 * a >= eta * b, (eta, b, w)
                n += 1
                s = Fr(4 * a) / (eta * b)
                if worst is None or s < worst[0]:
                    worst = (s, eta, b, w)
    # mutant window w <= G//2 + 1 must fail somewhere, and 3a in place of 4a must fail somewhere
    mut1 = mut2 = None
    for eta in etas:
        for b in range(int(-(-Fr(20) // eta)), int(-(-Fr(20) // eta)) + 20000):
            G = int(3 * eta * ((b + 3) // 5))
            w = G // 2 + 1
            if mut1 is None and w <= G and 4 * (G - w) < eta * b:
                mut1 = (eta, b, w)
            if mut2 is None and 3 * (G - G // 2) < eta * b:
                mut2 = (eta, b)
    print("guard: cuts checked", n, "least 4a/(eta b)", float(worst[0]), worst[1:], "mutant window", mut1, "mutant 3a", mut2)

# (a) clearing: with H <= A_p^a for all p | b, every r b^a / q (0<q<=H) has a reduced denominator coprime to b, <= H.
# Compare with the exact criterion floor(log_p H) <= a v_p(b) (N6.1).
def clearing_check():
    cases = 0; mism = 0
    for b in range(2, 301):
        f = factor(b)
        for a in range(1, 5):
            Hmax = 2000
            first_bad = None  # least q with a prime of b left in the reduced denominator of r b^a / q
            for q in range(1, Hmax + 1):
                xs = [Fr(r * b ** a, q) % 1 for r in (-7, -1, 0, 1, 5)]
                assert all(x.denominator <= q for x in xs)
                if any(gcd(x.denominator, b) != 1 for x in xs):
                    first_bad = q
                    break
            for H in range(1, Hmax + 1):
                ok = first_bad is None or H < first_bad
                exact = all(p ** (a * e + 1) > H for p, e in f.items())
                suff = all((p ** e) ** a >= H for p, e in f.items())
                cases += 1
                if ok != exact:
                    mism += 1
                assert (not suff) or ok
    print("clearing: (b,a,H) cases", cases, "b<=300 a<=4 H<=2000; mismatches with the exact criterion", mism)

# (c) divisor charge: (e r + 1)^16 <= (p^e)^m for every component and m >= 192, r <= 6m; product over many components.
def tv_check():
    # per component, at the boundary components 2^200 and the least p^e >= 2^200, and also with NO size bound
    worst_free = None
    for p in (2, 3, 5, 7, 11, 13, 101, 65537):
        for e in range(1, 60):
            for m in (192, 193, 200, 500):
                r = 6 * m
                lhs = (e * r + 1) ** 16
                assert lhs <= (p ** e) ** m
                if p == 2 and e == 1 and m == 192:
                    worst_free = (lhs.bit_length(), m)
    # many components near the threshold: all primes below X, each raised to the least power >= 2^200
    for X in (50, 200, 450):
        ps = primes_below(X)
        comps = []
        for p in ps:
            e = 1
            while p ** e < 2 ** 200:
                e += 1
            comps.append((p, e))
        logb = sum(e * __import__("math").log2(p) for p, e in comps)
        for m in (192, 300):
            for r in (5 * m, 6 * m):
                tau = 1
                for p, e in comps:
                    tau *= e * r + 1
                b_m_bits = sum(e * m * __import__("math").log2(p) for p, e in comps)
                # exact: tau^16 <= b^m
                bm = 1
                for p, e in comps:
                    bm *= p ** (e * m)
                assert tau ** 16 <= bm
        print("tv: X", X, "components", len(comps), "log2 b", round(logb), "tau(b^r)^16 <= b^m holds at m=192,300")
    # (1+rs)^9-type bound with omega components would fail: show tau(b^r) vs (1+r s)^omega is irrelevant; report ratio
    print("tv: per-component bound holds even for A_p = 2 at m = 192: (6m+1)^16 has", worst_free[0], "bits <= 2^192")

# (c)/(d) the survival count: a uniform mod D = p^beta, (u, v) with gcd(u, v, p) = 1; Pr[D | a(2u+3va)] <= 7/J,
# J = p^ceil(beta/2). Exhaustive at small p, beta; also the sharper constant.
def survival_check():
    worst = Fr(0)
    for p in (2, 3, 5, 7):
        for beta in range(1, 9 if p < 5 else 6):
            D = p ** beta
            if D > 3000:
                continue
            J = p ** (-(-beta // 2))
            for u in range(D):
                for v in range(D):
                    if u % p == 0 and v % p == 0:
                        continue
                    cnt = sum(1 for a in range(D) if (a * (2 * u + 3 * v * a)) % D == 0)
                    ratio = Fr(cnt, D) * J
                    assert ratio <= 7, (p, beta, u, v, cnt)
                    if ratio > worst:
                        worst = ratio
    print("survival: max Pr*J over p in 2,3,5,7 small beta:", worst, "(claim <= 7)")

# (d) the one-step bound and its sum, exact in powers of two, worst case c = 2^200, b = 2^1600.
def transfer_check(upto=200000):
    # E_i := 16^i * 4 * sqrt(112 c^{-(m-1)/2} + 256 b^{-m/16}); compare E_i^2 with (2^{4i+7-50(m-1)})^2 and with (T_{i-1}-T_i)^2.
    lc, lb = 200, 1600
    bad = 0
    for i in range(1153, upto):
        m = i // 6
        # all quantities are 2^(integer) or sums of two: exact with Fractions of powers of two
        X = Fr(1, 2 ** (lc * (m - 1) // 2)) if (lc * (m - 1)) % 2 == 0 else None
        if X is None:
            raise SystemExit("odd exponent")
        Y = Fr(1, 2 ** (lb * m // 16))
        Esq = (16 ** i * 4) ** 2 * (112 * X + 256 * Y) if i < 1200 else None
        if Esq is not None:
            Ei_bound = Fr(2 ** (4 * i + 7), 2 ** (50 * (m - 1)))
            assert Esq <= Ei_bound ** 2
            Ti = Fr(1, 2 ** (4 * i)); Tim1 = Fr(1, 2 ** (4 * (i - 1)))
            assert Ei_bound <= Tim1 - Ti
        # integer form for the rest: 4i+7-50(m-1) <= -4i + log2(15)  <=>  8i + 7 <= 50(m-1) + 3 (15 >= 8)
        if not (8 * i + 7 <= 50 * (m - 1)):
            bad += 1
    print("transfer: i from 1153 to", upto - 1, "violations of 8i+7 <= 50(m-1):", bad)
    # the least i with 8i+7 <= 50(m-1) holding from there on
    last_fail = max(i for i in range(1, 2000) if not (8 * i + 7 <= 50 * (i // 6 - 1)))
    print("transfer: 8i+7 <= 50(m-1) for every i >", last_fail)
    # weighted budget: high <= 2a, sum E_i <= T_1152 = 2^-4608 <= 1/1000; package needs h1 <= 2a/1000 (and any h1 <= 0.035a)
    assert Fr(1, 2 ** 4608) <= Fr(1, 1000)
    print("transfer: total drift per inventory <= 2^-4608; weighted <= 2a*2^-4608 <= 2a/1000")
    # mutant: c = 2^96 (saving 2^{-24(m-1)}) against 16^i = 2^{4i}: exponent 4i+7-24(m-1) grows -> not summable
    e = [4 * i + 7 - 24 * (i // 6 - 1) for i in (1153, 6000, 60000)]
    print("transfer mutant c=2^96: log2 E_i at i=1153,6000,60000:", e)
    # threshold on c for decay: need log2(c)/4 * (m-1) > 4i asymptotically, i.e. log2 c > 96
    # many components near K: E_i does not depend on their number (per-mode choice of one component)

# (f) density and progression: exhaustive over one period for K = 6, 8, 10, 12 against the product formula.
def density_check():
    for K in (6, 8, 10, 12):
        ps = [p for p in primes_below(K)]
        D = {}
        for p in ps:
            d = p
            while d < K:
                d *= p
            D[p] = d
        period = 1
        for p in ps:
            period *= D[p]
        if period > 4_000_000:
            print("density: K", K, "period", period, "skipped exhaustive count")
            continue
        good = 0
        for b in range(1, period + 1):
            if b % 4 == 3 or b % 5 == 1:
                continue
            ok = True
            for p in ps:
                if b % p == 0 and b % D[p] != 0:
                    ok = False
                    break
            if ok:
                good += 1
        dens = Fr(1)
        for p in ps:
            if p == 2:
                dens *= Fr(1, 4) + Fr(1, D[p])
            elif p == 5:
                dens *= Fr(3, 5) + Fr(1, D[p])
            else:
                dens *= 1 - Fr(1, p) + Fr(1, D[p])
        assert dens * period == good, (K, dens * period, good)
        print("density: K", K, "period", period, "count", good, "formula", dens, "=", float(dens))
    # the residue test against the factorisation directly, K = 10, b < 20000
    K = 10
    Dp = {2: 16, 3: 27, 5: 25, 7: 49}
    for b in range(1, 20000):
        direct = all(p ** e >= K for p, e in factor(b).items())
        via = all(not (b % p == 0 and b % d != 0) for p, d in Dp.items())
        assert direct == via
    print("density: residue test = factorisation test for b < 20000 at K = 10")

# M = 20 (N+1) (K!)^K: every positive multiple is admissible, >= N, all components >= K
def multiples_check():
    from math import factorial
    for K, N in ((6, 10), (7, 3), (9, 1)):
        M = 20 * (N + 1) * factorial(K) ** K
        for j in (1, 2, 3, 7, 11, 13, 997):
            b = M * j
            assert b >= N and b % 4 != 3 and b % 5 != 1
            # components: only need the primes <= K (others exceed K from the prime itself)
            for p in primes_below(K + 1):
                e = 0; t = b
                while t % p == 0:
                    t //= p; e += 1
                assert p ** e >= K
    print("multiples: checked")

# 87-prime example and the 80-prime claim
def example_check():
    import math
    for X in (450,):
        ps = primes_below(X)
        comps = []
        for p in ps:
            A = p
            while A < X:
                A *= p
            comps.append(A)
        b = 1
        for A in comps:
            b *= A
        assert all(X <= A < X * X for A in comps)
        assert max(comps) ** 40 < b
        print("example: X", X, "primes", len(ps), "components in [X, X^2), max^40 < b:", True, "b % 20 == 0:", b % 20 == 0)

if __name__ == "__main__":
    which = sys.argv[1:] or ["guard", "clearing", "tv", "survival", "transfer", "density", "multiples", "example"]
    for w in which:
        globals()[w + "_check"]()
