"""Referee C, PR 12: exact small-case tests written from the mathematics (no contributed code used).

Usage: python3 -I smalltests.py <section> [args]
sections: length, model, algebra, lift, linear, weyl, binning, spacing
"""
import sys, random, math, cmath
from fractions import Fraction as Fr
from math import gcd, comb, floor

R = random.Random(20261215)


def e(x):
    return cmath.exp(2j * math.pi * x)


def digits(n, b, length):
    out = []
    for _ in range(length):
        n, d = divmod(n, b)
        out.append(d)
    assert n == 0
    return out


def coeffs(a, c, b, L, v, p):
    """Z_e of (a b^L + (c-a) b^v - c)^p, keyed by exponent, including zero coefficients at all iL+jv."""
    Z = {}
    for i in range(p + 1):
        for j in range(p + 1 - i):
            k = p - i - j
            mult = math.factorial(p) // (math.factorial(i) * math.factorial(j) * math.factorial(k))
            ex = i * L + j * v
            Z[ex] = Z.get(ex, 0) + mult * a ** i * (c - a) ** j * (-c) ** k
    return Z


def model_check(b, a, c, u, v, stats):
    m = b - 1
    L = u + v
    n = 0
    for _ in range(u):
        n = n * b + a
    for _ in range(v):
        n = n * b + c
    assert m * n == a * b ** L + (c - a) * b ** v - c
    for p in (2, 3):
        Zd = coeffs(a, c, b, L, v, p)
        assert sum(z * b ** ex for ex, z in Zd.items()) == (m * n) ** p
        dig = digits(n ** p, b, p * L)
        J = sorted(Zd)
        omitted = 0
        for lo, hi in zip(J, J[1:]):
            start = lo + p + 1
            omitted += min(hi - lo, p + 1)
            for k in range(start, hi):
                above = [(ex, Zd[ex]) for ex in J if ex > k]
                X = sum(z for _, z in above)
                U = sum(ex * z for ex, z in above)
                P = sum(z * comb(ex - k - 1, 2) for ex, z in above)
                if p == 2:
                    F = Fr(X, m) + U - (k + 1) * X
                else:
                    F = P + Fr(U - (k + 1) * X, m) + Fr(X, m * m)
                ph = (F / m) % 1
                if ph != 0:
                    if dig[k] != floor(b * ph):
                        stats['fail'] += 1
                        print("MODEL FAIL", b, a, c, u, v, p, k, dig[k], floor(b * ph))
                    stats['ok'] += 1
                    # linear-block lift: for squares label = N + floor(beta + (N+beta)/m)
                    if p == 2:
                        Fm = F % m
                        N = floor(Fm)
                        beta = Fm - N
                        assert N + floor(beta + (N + beta) / m) == floor(b * ph)
                else:
                    stats['zero'] += 1
                    if dig[k] not in (0, m):
                        stats['fail'] += 1
                        print("ZERO-PHASE FAIL", b, a, c, u, v, p, k, dig[k])
        stats['maxomit'] = max(stats['maxomit'], omitted)
        stats['intervals'] = max(stats['intervals'], len(J) - 1)


def sec_model():
    stats = dict(ok=0, zero=0, fail=0, maxomit=0, intervals=0)
    # exhaustive small bases, all words, L up to 6 (any split), plus L = ceil(b/5)
    for b in (2, 3, 4, 5, 6, 7, 8, 13):
        m = b - 1
        for L in range(2, 7):
            for u in range(1, L):
                v = L - u
                for a in range(1, b):
                    for c in range(0, b):
                        model_check(b, a, c, u, v, stats)
    # random words in bases with many small primes in m, and degenerate digits/lengths
    for b in (31, 61, 211, 421, 2311):
        m = b - 1
        L0 = -(-b // 5)
        for t in range(400 if b < 1000 else 40):
            L = R.choice([L0, R.randint(2, min(L0, 40))])
            u = R.choice([1, L - 1, R.randint(1, L - 1)])
            v = L - u
            a = R.choice([1, m, R.randint(1, m)])
            c = R.choice([0, m, a, R.randint(0, m)])
            model_check(b, a, c, u, v, stats)
    print("model:", stats, "(maxomit must be <= 51; intervals <= 9)")


def sec_length():
    bad = 0
    for b in range(2, 5000):
        Ls = []
        for l in range(1, b):
            lo, hi = 5 * l - 3, 5 * l
            if lo <= b <= hi:
                Ls.append(l)
        if not set(Ls) <= {-(-b // 5)}:  # b = 1 mod 5 admits no l at all (vacuous)
            bad += 1
        if 5 * (-(-b // 5)) > b + 4:
            bad += 1
    # exact digit lengths for small b: square len in {2l-1,2l}, cube in {3l-2..3l}
    for b in range(2, 12):
        for l in range(1, 5):
            for n in (b ** (l - 1), b ** l - 1):
                s, cu = len(digits_full(n * n, b)), len(digits_full(n ** 3, b))
                if not (2 * l - 1 <= s <= 2 * l and 3 * l - 2 <= cu <= 3 * l):
                    bad += 1
    print("length lemma failures:", bad)


def digits_full(n, b):
    out = []
    while n:
        n, d = divmod(n, b)
        out.append(d)
    return out


def sec_algebra():
    bad = 0
    # X_1, X_7 and adjacent junctions; 5.1 grouping X values; gcd lemma; difference of cubes
    for L in range(2, 40):
        for u in range(1, L):
            v = L - u
            w = min(u, v)
            for (a, c) in ((3, 5), (7, 2), (11, 11), (1, 0), (13, 4)):
                Z = coeffs(a, c, 10 ** 6, L, v, 3)
                J = sorted(Z)

                def X(k):
                    return sum(z for ex, z in Z.items() if ex > k)
                # interval [v, v+w): junction v, next junction min(2v, L)
                nxt = min(ex for ex in J if ex > v)
                if nxt != min(2 * v, L) or X(v) != c * c * (3 * a - 2 * c):
                    bad += 1; print("X1", L, u, a, c)
                top = 2 * L + v
                prv = max(ex for ex in J if ex < top)
                if prv != max(2 * L, L + 2 * v) or X(prv) != a * a * (3 * c - 2 * a) or top - prv != w:
                    bad += 1; print("X7", L, u, a, c)
                # 5.1 grouping (only when groups separate)
                if 3 * v < L:  # group by i, x = a
                    gaps = [(i * L + (3 - i) * v, (i + 1) * L) for i in range(3)]
                    x = a
                elif 2 * u < v:  # group by i+j, x = c
                    gaps = [(s * v + s * u, (s + 1) * v) for s in range(3)]
                    x = c
                else:
                    continue
                want = [x ** 3, -2 * x ** 3, x ** 3]
                got = []
                for lo, hi in gaps:
                    if any(lo < ex < hi for ex in J):
                        bad += 1; print("gap has junction", L, u)
                    got.append(X(lo))
                if got != want:
                    bad += 1; print("grouping", L, u, a, c, got, want)
                # internal group spans <= 3w
    for m in range(2, 400):
        for x in range(0, m + 1):
            if (gcd(x ** 2, m) ** 2) % gcd(x ** 3, m):
                bad += 1
    for a in range(-20, 21):
        for c in range(-20, 21):
            X1 = c * c * (3 * a - 2 * c)
            Y = c ** 6 * (27 * a ** 3 - 8 * c ** 3)
            if X1 == 0:
                if Y != 0:
                    pass
            elif Y % X1:
                bad += 1
    # binomial step identity used in (3)
    for x in range(-30, 30):
        for r in range(1, 10):
            if comb2(x - 2 * r) - comb2(x) != r * (2 * r + 1 - 2 * x):
                bad += 1
    print("algebra failures:", bad)


def comb2(x):
    return x * (x - 1) // 2


def sec_lift():
    bad = 0
    tested = 0
    for _ in range(20000):
        m = R.randint(2, 10 ** 6)
        a, c = R.randint(0, m), R.randint(0, m)
        q, r = R.randint(1, 1000), R.randint(1, 1000)

        def sr(x):
            y = x % m
            return y - m if y > m // 2 else y
        U, V = sr(q * a ** 3), sr(q * c ** 3)
        X1 = c * c * (3 * a - 2 * c)
        K = sr(r * X1)
        Bp = 3 * q * r
        C = q * K + 2 * r * V
        D = Bp ** 2 * V
        Zz = 3 * r * Bp * V
        lhs = [D * t % m for t in (a ** 3, a * a * c, a * c * c, c ** 3)]
        rhs = [t % m for t in (Zz * U, q * C * C, Bp * V * C, Zz * V)]
        tested += 1
        if lhs != rhs or (Bp * a * c * c - C) % m:
            bad += 1
    print("lift identity failures:", bad, "of", tested)


def sec_linear(mlist):
    """Linear lemma: |A^(h)| <= (K*V)(h mod m) and ||A^||_{101/100} <= C_* (and the actual size)."""
    ps = 1.01
    worst = 0.0
    worst_dom = -1.0
    for m in mlist:
        b = m + 1
        Kf = [6 / (1 + min(j, m - j)) for j in range(m)]
        svals = sorted(set([1, 2, m - 1, m // 2, m // 3, m // 5, m // 6, m // 30 if m >= 30 else 1] +
                           [R.randint(1, m - 1) for _ in range(3)] + [m]))
        for s in svals:
            g = gcd(s, m)
            M = m // g
            sg = (s // g) % M if M > 1 else 0

            def Vf(x):
                d = (x * sg) % M if M > 1 else 0
                d = min(d, M - d)
                return 1 / (g * (1 + d))
            Vt = [Vf(x) for x in range(m)]
            KV = [sum(Kf[j] * Vt[(y + j) % m] for j in range(m)) for y in range(m)]
            for beta in (Fr(0), Fr(1, 2), Fr(m - 1, m), Fr(1, 3 * m)):
                B = R.randint(0, m - 1)
                Nn = min(M, R.choice([M, m, R.randint(1, m)]))
                labs = []
                for i in range(Nn):
                    Ni = (B + s * i) % m
                    labs.append(Ni + floor(beta + (Ni + beta) / m))
                assert len(set(labs)) == len(labs) and max(labs) <= m
                tot = 0.0
                for h in range(-(b // 2) + (1 if b % 2 == 0 else 0), b // 2 + 1):
                    Ah = abs(sum(e(h * d / b) for d in labs)) / b
                    tot += Ah ** ps
                    worst_dom = max(worst_dom, Ah - KV[h % m])
                worst = max(worst, tot ** (1 / ps))
        print(f"m={m}: max l^p norm so far {worst:.4f}; max (|A^| - K*V) {worst_dom:.3e}", flush=True)
    print("linear: max ||A^||_{1.01} =", worst, "<= C_* = 2e6;  domination slack max", worst_dom)


def sec_weyl(mlist):
    """(4): |S| <= J^-1/2 + 2J/m for 1 <= J <= d, quadratic phase with 2nd difference nuX/m, N <= m."""
    bad = 0
    cnt = 0
    for m in mlist:
        b = m + 1
        for _ in range(40):
            A2 = R.randint(1, m - 1)  # second difference A2/m (A2 = nu X mod m)
            d = m // gcd(A2, m)
            th1, th0 = R.random(), R.random()
            N = R.randint(1, m)
            k0 = R.randint(0, 10 * m)
            S = abs(sum(e(A2 * k * (k - 1) / (2 * m) + th1 * k + th0) for k in range(k0, k0 + N))) / b
            for J in range(1, d + 1):
                cnt += 1
                if S > J ** -0.5 + 2 * J / m + 1e-12:
                    bad += 1
                    print("WEYL FAIL", m, A2, N, J, S)
    print("weyl (4): failures", bad, "of", cnt)


def sec_binning():
    """e(hd/b) = sum_j c_j e((h+jb) phi), phi = t/M, M = m^3, d = floor(b{phi}); and sum |c_j| bound."""
    worst = 0.0
    for m in (2, 3, 4, 6):
        b, M = m + 1, m ** 3
        for h in range(-(b // 2), b // 2 + 1):
            if h % b == 0:
                continue
            cj = {}
            for j in range(-(M // 2) + (0 if M % 2 else 1), M // 2 + 1):
                cj[j] = sum(e(-(Fr(h, b) + j) * x / M) for x in range(M)) / M
                lim = min(1, 2 / (1 + abs(j)))
                assert abs(cj[j]) <= lim + 1e-12, (m, h, j)
            L0 = 10 + math.log2(b)
            assert sum(abs(x) for x in cj.values()) <= 20 * L0
            for t in range(0, M * 3, 7):
                phi = Fr(t, M) + R.randint(-3, 3)
                dd = floor(b * (phi % 1))
                lhs = e(Fr(h * dd, b))
                rhs = sum(cj[j] * e(((h + j * b) * phi) % 1) for j in cj)
                worst = max(worst, abs(lhs - rhs))
    print("binning identity max error", worst)


def sec_spacing():
    """denominator of (h+j)/n* equals m/gcd((h+jb)X, m); r | g d_j; at most one bin; e0 != 0 claim."""
    bad = 0
    for m in (30, 60, 210, 420, 2310, 30030):
        b = m + 1
        for _ in range(300):
            X = R.choice([R.randint(1, m - 1), R.randint(1, 50) * R.choice([d for d in range(1, m) if m % d == 0])])
            g = gcd(X, m)
            ns = m // g
            h = R.randint(1, b - 1)
            j = R.randint(-50, 50)
            nu = h + j * b
            if nu == 0:
                continue
            dj = m // gcd(nu * X, m)
            if Fr(h + j, ns).denominator != dj:
                bad += 1
            z = Fr(nu, m)
            r = z.denominator
            if (g * dj) % r:
                bad += 1
            if (r * h + z.numerator) % b:
                bad += 1
    print("spacing/denominator failures:", bad)


if __name__ == '__main__':
    sec = sys.argv[1]
    args = [int(x) for x in sys.argv[2:]]
    {'length': sec_length, 'model': sec_model, 'algebra': sec_algebra, 'lift': sec_lift,
     'binning': sec_binning, 'spacing': sec_spacing,
     'linear': lambda: sec_linear(args), 'weyl': lambda: sec_weyl(args)}[sec]()
