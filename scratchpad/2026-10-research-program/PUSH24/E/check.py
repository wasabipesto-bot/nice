"""Line E check script: exact tests of every new lemma of PROOF.md at toy sizes, and every numerical
inequality at its extreme parameters. Exit 1 on any failure. Standard library only.
Run: nice -n 19 timeout 300 python3 -I check.py"""
import sys, random, math
from fractions import Fraction as Fr
from itertools import product
from math import comb, gcd, log, log2, lgamma, exp

FAIL = []
def ok(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("FAIL:", msg)

rng = random.Random(20261212)

def primes_of(n):
    ps, p = [], 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0: n //= p
        p += 1
    if n > 1: ps.append(n)
    return ps

def divisors_of_power(b, lam):
    """all divisors of b^lam"""
    ds = [1]
    n = b
    for p in primes_of(b):
        e = 0
        while n % p == 0: n //= p; e += 1
        ds = [d * p ** k for d in ds for k in range(e * lam + 1)]
    return ds

# ---------------------------------------------------------------- §1 Lemma P (Res+ from the integrality chain)
def sec1():
    """PROOF Lemma P, algebraic part: with A = b^mu E2, B = b^mu E3 (D4.2),
    (a) mu >= 2s+lam and Q*gamma2 in Z  ==>  b^lam | Q(A + 3 a B);
    (b) mu < 2s+lam, mu >= s+lam+1, Q*gamma1*b^(mu-s)... i.e. Q*gamma1 in Z ==> b^lam | Q a (2A + 3aB),
    with a = n0 mod b^lam, NO coprimality of n0 with b."""
    hits_a = hits_b = 0
    for trial in range(4000):
        b = rng.choice([2, 3, 4, 6, 10, 12, 15, 30])
        s = rng.randint(1, 3); lam = rng.randint(1, 3)
        # positions >= s+lam, a few of them, powers 2/3
        k = rng.randint(1, 3)
        pos = list({(rng.choice((2, 3)), rng.randint(s + lam, s + lam + 5)) for _ in range(k)})
        h = [rng.randint(-b ** (t + 1) // 2, b ** (t + 1) - b ** (t + 1) // 2 - 1) for (_, t) in pos]
        if all(x == 0 for x in h): continue
        mu = max(t + 1 for (e, t), x in zip(pos, h) if x != 0)
        E2 = sum(Fr(x, b ** (t + 1)) for (e, t), x in zip(pos, h) if e == 2)
        E3 = sum(Fr(x, b ** (t + 1)) for (e, t), x in zip(pos, h) if e == 3)
        A, B = E2 * b ** mu, E3 * b ** mu
        ok(A.denominator == 1 and B.denominator == 1, "D4.2 numerators integral")
        A, B = int(A), int(B)
        # n0 deliberately often NOT coprime to b
        n0 = rng.randint(0, b ** (s + 2)) * rng.choice([1, 1, b, 2, 3, b * b])
        a = n0 % b ** lam
        g2 = b ** (2 * s) * (E2 + 3 * n0 * E3)
        g1 = b ** s * (2 * n0 * E2 + 3 * n0 * n0 * E3)
        for Q in range(1, 40):
            if mu >= 2 * s + lam and (Q * g2).denominator == 1:
                hits_a += 1
                ok((Q * (A + 3 * a * B)) % b ** lam == 0, f"Lemma P(a) b={b} s={s} lam={lam} pos={pos} h={h} n0={n0} Q={Q}")
            if s + lam + 1 <= mu < 2 * s + lam and (Q * g1).denominator == 1:
                hits_b += 1
                ok((Q * a * (2 * A + 3 * a * B)) % b ** lam == 0, f"Lemma P(b) b={b} s={s} lam={lam} pos={pos} h={h} n0={n0} Q={Q}")
                # and the stronger statement before reduction mod b^lam
                ok((Q * n0 * (2 * A + 3 * n0 * B)) % b ** (mu - s) == 0, "Lemma P(b) pre-reduction")
    print(f"§1 Lemma P: implication (a) tested on {hits_a} hits, (b) on {hits_b} hits")
    ok(hits_a > 100 and hits_b > 100, "§1 too few hits")

# ---------------------------------------------------------------- §2 Lemma C (counting resonant prefixes)
def sec2():
    n_tests = 0
    worst = 0.0
    for trial in range(600):
        b = rng.choice([2, 3, 4, 6, 8, 9, 10, 12, 18, 30])
        lam = rng.randint(1, 4 if b <= 6 else 3)
        M = b ** lam
        A = rng.randint(-3 * M, 3 * M); B = rng.randint(-3 * M, 3 * M)
        if rng.random() < 0.3: A = b * rng.randint(-M, M)  # force the case b | A, b !| B
        if rng.random() < 0.2: B = b * rng.randint(-M, M)
        if A % b == 0 and B % b == 0: continue
        Q = rng.randint(1, 12)
        half = (b // 2) ** lam
        # (i)
        c1 = sum(1 for a in range(M) if (Q * (A + 3 * a * B)) % M == 0)
        ok(c1 <= 3 * Q * half, f"Lemma C(i) b={b} lam={lam} A={A} B={B} Q={Q}: {c1} > {3 * Q * half}")
        # (ii) for several G0
        divs = divisors_of_power(b, lam)
        for G0 in (1, 2, 4, 8, 16, M):
            c2 = sum(1 for a in range(M) if gcd(a, M) <= G0 and (Q * a * (2 * A + 3 * a * B)) % M == 0)
            bound = 3 * Q * half * sum(g for g in divs if g <= G0)
            ok(c2 <= bound, f"Lemma C(ii) b={b} lam={lam} A={A} B={B} Q={Q} G0={G0}: {c2} > {bound}")
            if bound: worst = max(worst, c2 / bound)
            # the gcd-exceptional count
            c3 = sum(1 for a in range(M) if gcd(a, M) > G0)
            ok(c3 <= sum(Fr(M, g) for g in divs if g > G0), f"gcd-exceptional count b={b} lam={lam} G0={G0}")
            n_tests += 1
    print(f"§2 Lemma C: {n_tests} (b, lam, A, B, Q, G0) cases, worst count/bound in (ii) = {worst:.3f}")

# ---------------------------------------------------------------- §3 Lemma R (Rankin-type divisor sums)
def sec3():
    c = log2(2 + 2 ** 0.5)
    ok(c < 1.78, "log2(2+sqrt2) < 1.78")
    worst = 0
    bs = list(range(2, 3001)) + [2 * 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29, 2 ** 40, 6 ** 20]
    for b in bs:
        ps = primes_of(b)
        Pi = 1.0
        for p in ps: Pi /= (1 - p ** -0.5)
        worst = max(worst, log(Pi) / log(b))
        ok(Pi <= b ** c * (1 + 1e-12), f"Pi_b <= b^log2(2+sqrt2) at b={b}")
    for trial in range(300):
        b = rng.choice([6, 10, 12, 30, 60, 210, 2, 3]); lam = rng.randint(1, 4)
        ps = primes_of(b); Pi = 1.0
        for p in ps: Pi /= (1 - p ** -0.5)
        divs = divisors_of_power(b, lam)
        for G0 in (1, 3, 10, 100, 1000):
            ok(sum(g for g in divs if g <= G0) <= G0 ** 1.5 * Pi + 1e-9, f"Rankin low b={b} lam={lam} G0={G0}")
            ok(sum(1 / g for g in divs if g > G0) <= G0 ** -0.5 * Pi + 1e-12, f"Rankin high b={b} lam={lam} G0={G0}")
    print(f"§3 Lemma R: max log Pi_b / log b over {len(bs)} bases = {worst:.4f} (bound {c:.4f})")

# ---------------------------------------------------------------- §4 Lemma B (multivariate Bonferroni)
def sec4():
    n = 0
    for q in (1, 2, 3):
        for Y in product(range(7), repeat=q):
            for y in product(range(4), repeat=q):
                ind = 1 if tuple(Y) == tuple(y) else 0
                def T(k):
                    tot = 0
                    for kap in product(range(k + 1), repeat=q):
                        if sum(kap) != k: continue
                        pr = 1
                        for i in range(q):
                            pr *= comb(y[i] + kap[i], y[i]) * comb(Y[i], y[i] + kap[i])
                        tot += pr
                    return tot
                full = sum((-1) ** k * T(k) for k in range(0, sum(Y) + 2))
                ok(full == ind, f"Lemma B identity q={q} Y={Y} y={y}")
                for K in range(1, 6):
                    part = sum((-1) ** k * T(k) for k in range(K))
                    ok(abs(ind - part) <= T(K), f"Lemma B truncation q={q} Y={Y} y={y} K={K}")
                n += 1
    print(f"§4 Lemma B: identity and truncation bound on {n} (Y, y) pairs, K = 1..5")

# ---------------------------------------------------------------- §5 Lemma F (mixed factorial moments, model)
def sec5():
    n = 0
    for (g, b) in ((3, 3), (4, 3), (4, 4), (5, 3), (3, 5)):
        for q in (1, 2, 3):
            if q > b: continue
            for mvec in product(range(3), repeat=q):
                Msum = sum(mvec)
                if Msum > g: continue
                tot = Fr(0)
                for w in product(range(b), repeat=g):
                    pr = 1
                    for i in range(q):
                        pr *= comb(sum(1 for d in w if d == i), mvec[i])
                    tot += pr
                tot /= b ** g
                pred = Fr(math.perm(g, Msum), b ** Msum)
                for mi in mvec: pred /= math.factorial(mi)
                ok(tot == pred, f"Lemma F g={g} b={b} m={mvec}")
                n += 1
    print(f"§5 Lemma F: {n} exact cases")

# ---------------------------------------------------------------- §6 Proposition M at toy size with exact k-wise uniformity
def sec6():
    """A Reed-Solomon code over F_p (polynomials of degree < k evaluated at g points) is exactly k-wise uniform,
    so E1 holds for it with error 0 for j <= k. Proposition M then gives
    |E (N_A)_q - E_model (N_A)_q| <= (b)_q [3 e^q q^K/K! + 3 q^K / K!]  with K = floor((k+1)/2)."""
    for (p, g, k) in ((7, 6, 4), (5, 5, 4), (7, 7, 5), (11, 4, 3)):
        pts = list(range(g))
        words = []
        for coeffs in product(range(p), repeat=k):
            words.append(tuple(sum(c * x ** i for i, c in enumerate(coeffs)) % p for x in pts))
        # sanity: k-wise uniform
        for J in [tuple(rng.sample(range(g), min(k, g))) for _ in range(5)]:
            cnt = {}
            for w in words:
                key = tuple(w[t] for t in J); cnt[key] = cnt.get(key, 0) + 1
            ok(len(cnt) == p ** len(J) and len(set(cnt.values())) == 1, "RS code k-wise uniform")
        K = (k + 1) // 2
        # the per-y inequality of Lemma M1 with eps = 0: |P(Y_V = y) - P_model(Y_V = y)| <= 2 q^K' / (K'! y!)
        # for every K' >= 1 with |y| + K' <= k (true side: E1 exact up to order k)
        nper = 0
        for q in (1, 2):
            V = tuple(range(q))
            for y in product(range(k + 1), repeat=q):
                for K2 in range(1, k + 1 - sum(y)):
                    def P(dist, weight):
                        return sum(1 for w in dist if tuple(sum(1 for d in w if d == v) for v in V) == y) * weight
                    diff = abs(P(words, Fr(1, len(words))) - P(product(range(p), repeat=g), Fr(1, p ** g)))
                    yf = 1
                    for yi in y: yf *= math.factorial(yi)
                    ok(diff <= Fr(2 * q ** K2, math.factorial(K2) * yf), f"Lemma M1 p={p} g={g} k={k} y={y} K={K2}")
                    nper += 1
        print(f"  §6 p={p} g={g} k={k}: per-y inequality on {nper} (q, y, K) cases")
        for A in ({0}, {1}, {2}, {0, 1}):
            for q in (1, 2, 3):
                def fm(dist_words, weight):
                    tot = Fr(0)
                    for w in dist_words:
                        counts = [0] * p
                        for d in w: counts[d] += 1
                        N = sum(1 for c in counts if c in A)
                        tot += math.perm(N, q) if N >= q else 0
                    return tot * weight
                true = fm(words, Fr(1, len(words)))
                model = fm(product(range(p), repeat=g), Fr(1, p ** g))
                bound = math.perm(p, q) * (3 * exp(q) * q ** K / math.factorial(K) + 3 * q ** K / math.factorial(K))
                ok(abs(float(true - model)) <= bound, f"Prop M toy p={p} g={g} k={k} A={A} q={q}")
                print(f"  §6 p={p} g={g} k={k} A={sorted(A)} q={q}: |diff| = {abs(float(true - model)):.4f}, bound {bound:.2f}")
    print("§6 Proposition M (error-0 case) checked")

# ---------------------------------------------------------------- §7 numerical inequalities at extreme parameters
def params(b_log2_floor, j, rho, sigma):
    d = 3 * j + rho
    kap = 26 * d + 1
    W = 160 * j + 53 * rho + sigma + 5
    ok(4 * j + rho + 2 * kap + sigma + 3 == W, "W identity")
    lam = 4 * (W * (b_log2_floor + 1) + j + 4)
    return d, kap, W, lam

def sec7():
    # (N3) es_chain constants: 2^80 b^(26d) <= b^kap and 2^68 b^(22d) <= b^kap for b >= 2^80 (exponents of 2)
    for d in (4, 10, 1000, 10 ** 6):
        kap = 26 * d + 1
        ok(80 + 26 * d * 80 <= kap * 80, "C <= b^kap at b=2^80")
        ok(68 + 22 * d * 80 <= kap * 80, "Q <= b^kap at b=2^80")
    # (N1) exceptional proportions, in log2, at b = 2^k (worst case for 2^(ell+1) > b is b just below 2^(ell+1);
    # we use only 2^(ell+1) > b, so check the inequality chain with log2 b = ell + 1 - tiny and = ell)
    worst = -1e9
    for k in (100, 101, 200, 1000, 10 ** 5):
        for lb in (k, k + 1 - 1e-9):
            ell = k
            for j in (1, 2, 4, 6, 50, 1000):
                for rho in (1, 2, 6, 30):
                    for sigma in (0, 1, 14, 100):
                        d, kap, W, lam = params(ell, j, rho, sigma)
                        # log2 of #E_res / b^lam bound: 12 * 2^j * b^(4j+rho+2kap+2) * 2^(-lam/4), want < 0.75 b^(-sigma-1)... <= b^-sigma/2
                        res = log2(12) + j + (4 * j + rho + 2 * kap + 2) * lb - lam / 4
                        gcdp = 1.78 * lb - lam / 4
                        tot = log2(2 ** res + 2 ** gcdp) if max(res, gcdp) > -1000 else max(res, gcdp) + 1
                        worst = max(worst, tot + sigma * lb)
                        ok(tot <= -sigma * lb, f"N1 exceptional proportion k={k} j={j} rho={rho} sigma={sigma}")
    print(f"§7 N1: max log2(#E/b^lam) + sigma*log2 b = {worst:.2f} (must be <= 0)")
    # (N2) b >= 64 (W + h) log2 b  ==>  3 lam + kap <= m = L - 1 - h, and 3m <= b - 1 (positions t + 1 <= b)
    cnt = 0
    for j in (1, 3, 6, 40, 1000, 10 ** 5):
        for rho in (1, 2, 50):
            for sigma in (0, 14, 200):
                for h in (0, 1, 10, 10 ** 4):
                    # least b of the form 2^100 * 1.0x satisfying the hypothesis, and a few above it
                    W = 160 * j + 53 * rho + sigma + 5
                    lo, hi = 2 ** 100, 2 ** 100
                    while not hi >= 64 * (W + h) * log2(hi): hi *= 2
                    while lo < hi:  # bisection on the integer b
                        mid = (lo + hi) // 2
                        if mid >= 64 * (W + h) * log2(mid): hi = mid
                        else: lo = mid + 1
                    for b in (lo, lo + 1, lo + 2, lo + 3, lo + 4, 2 * lo + 1, 3 * lo + 2):
                        if b % 5 == 1: continue
                        ell = b.bit_length() - 1
                        d, kap, W2, lam = params(ell, j, rho, sigma)
                        L = (b + 3) // 5
                        m = L - 1 - h
                        ok(3 * lam + kap <= m, f"N2 3lam+kap<=m b={b} j={j} rho={rho} sigma={sigma} h={h}")
                        ok(3 * m <= b - 1, "N2 3m <= b-1")
                        cnt += 1
    print(f"§7 N2: size condition checked at {cnt} (b, j, rho, sigma, h) at the threshold")
    # (N4) K >= e^2 q + rho ln b  ==>  q^K / K! <= b^-rho  (lgamma), and (eq/K)^K <= e^-K
    for lnb in (100 * log(2), 1000 * log(2)):
        for q in (1, 2, 5, 30, 1000, 10 ** 5):
            for rho in (1, 2, 3, 20, 500):
                K = math.ceil(math.e ** 2 * q + rho * lnb)
                lhs = K * log(q) - lgamma(K + 1)
                ok(lhs <= -rho * lnb + 1e-9, f"N4 q={q} rho={rho}")
    # (N5) 2e^{2q} + 3e^q + 3 <= 8 e^{2q}
    for q in range(1, 200):
        ok(2 * math.e ** (2 * q) + 3 * math.e ** q + 3 <= 8 * math.e ** (2 * q), "N5")
    # (N6) variance constant: with rho >= 2 and b >= 2^100, Var_x <= b + 8e^4 + 8e^2 + 16e^2 <= 2b
    ok(8 * math.e ** 4 + 8 * math.e ** 2 + 16 * math.e ** 2 + 1 < 2 ** 100, "N6")
    # (N7) partial top blocks: 2 b^m / ((b^(1/3) - 1) b^(L-1) - 1) <= 3 b^(-1/3-h), in logs at b = 2^100..
    for k in (100, 150, 1000):
        lb = k * log(2)
        for h in (0, 1, 5):
            # log of LHS with b^(L-1) huge: 2 b^(-h) / (b^(1/3) - 1 - b^-(L-1)) ; b^-(L-1) negligible
            lhs = log(2) - h * lb - log(exp(lb / 3) - 1 - 1e-30)
            rhs = log(3) - (1 / 3 + h) * lb
            ok(lhs <= rhs, f"N7 k={k} h={h}")
    # (N8) edge count: b - g = b - 5m + 2kap + 2 + 2s + 2lam, and 0 <= b-(5L-5-5h)... check exactly for all t
    for b in range(10 ** 4, 10 ** 4 + 50):
        if b % 5 == 1: continue
        L = (b + 3) // 5
        for (h, s, lam, kap) in ((0, 3, 3, 2), (2, 5, 4, 7)):
            m = L - 1 - h
            g = (2 * m - kap - 2 - (s + lam) + 1) + (3 * m - kap - 2 - (s + lam) + 1)
            ok(2 * s + 2 * lam + 2 * kap + 5 * h + 4 <= b - g <= 2 * s + 2 * lam + 2 * kap + 5 * h + 7, f"N8 b={b}")
    print("§7 N3-N8 checked")

# ---------------------------------------------------------------- §8 I_b is the interval of the four cases (small b, exact)
def sec8():
    def ln(x, b):
        c = 0
        while x: x //= b; c += 1
        return c
    for b in range(7, 120):
        if b % 5 == 1: continue
        L = (b + 3) // 5
        t = (b + 3) % 5
        # alpha, beta as exact predicates on n: u = n / b^(L-1)
        # case table: b = 5L-3+t; t=0: [1, b^(1/3)); t=1: [b^(1/3), b^(1/2)); t=2: [b^(1/2), b^(2/3)); t=3: [b^(2/3), b)
        P = b ** (L - 1)
        def in_case(n):
            if t == 0: return P <= n and n ** 3 < b * P ** 3
            if t == 1: return b * P ** 3 <= n ** 3 and n * n < b * P * P
            if t == 2: return b * P * P <= n * n and n ** 3 < b * b * P ** 3
            return b * b * P ** 3 <= n ** 3 and n < b * P
        for trial in range(400):
            n = rng.randrange(1, b ** (L + 1))
            ok((ln(n * n, b) + ln(n ** 3, b) == b) == in_case(n), f"I_b case table b={b} n={n}")
    print("§8 I_b = the interval of the case table (random n, b < 120)")

for f in (sec1, sec2, sec3, sec4, sec5, sec6, sec7, sec8):
    f()
print("RESULT:", "FAIL (%d)" % len(FAIL) if FAIL else "all checks passed")
sys.exit(1 if FAIL else 0)
