# PR 84 referee A: the written construction of NOTES.md, executed literally in exact arithmetic, plus exact ends.
# For each (h, m = hN, a, Z) with gcd(a,h)=1 and x = Z + aN a unit, and each end eps:
#  - checks every algebraic identity of §1 exactly (x^2 = mB+s, X = Z+Ne, Rs = 1 mod m, u even, (1),
#    F(k) - eps x^2/m = J0+tau+sigma, (2) with |delta| < 5/m) at the k used;
#  - performs the selection of §2 (orbit case / shared case, as written) and records which case;
#  - sweeps k0 + eps W lambda, 0 <= lambda <= n, and finds a hit of the shortened interval (§3);
#  - at the hit checks (i), (ii) of Lemma A, the address rho = Rj mod m in [7, m/10 - 7], |k| <= K*,
#    and then the ACTUAL digits: cube digit at k (from the b-adic / b-ary expansions by my own code, not [X5.1])
#    equals the square digit at address rho (high: digit rho+1 of (x/m)^2; low: b-adic digit rho-1 of x^2/m^2);
#  - computes J(x), K(x) exactly from the [C12] definitions (my own digit code) and checks < ceil(m/10).
from fractions import Fraction as Fr
from math import gcd, isqrt
import sys, random

def C(k):
    return k * (k - 1) // 2

def frac(q):
    return q - (q.numerator // q.denominator)

def hi_digit(p, q, b, j):  # digit j >= 1 after the point of p/q in base b, 0 <= p/q < 1
    return (b * (p * pow(b, j - 1, q) % q)) // q

def lo_digit(p, q, b, kappa):  # b-adic digit kappa of p/q, gcd(q,b)=1, valid when the tail p_kappa <= 0 (see report)
    r = p * pow(pow(b, kappa, q), -1, q) % q
    pk = r - q if r > 0 else 0
    return pk * pow(q, -1, b) % b

def lo_digits_iter(p, q, b, count):
    qi = pow(q, -1, b)
    out = []
    for _ in range(count):
        d = p * qi % b
        out.append(d)
        p = (p - d * q) // b
    return out

def ends(x, m):
    """Exact J(x), K(x) from the [C12] definitions, with early stop at the first repetition."""
    b = m + 1
    L = -(-b // 5)
    # J: low positions 0..v-1 of x^2/m^2 and -x^3/m^3 all distinct
    qs, qc = m * m, m ** 3
    ps, pc = x * x, -x ** 3
    qsi, qci = pow(qs, -1, b), pow(qc, -1, b)
    seen = set(); v = 0
    while v < L - 1:
        ds = ps * qsi % b; ps = (ps - ds * qs) // b
        dc = pc * qci % b; pc = (pc - dc * qc) // b
        if ds in seen or dc in seen or ds == dc:
            break
        seen.add(ds); seen.add(dc); v += 1
    J = v
    # K: digits z2+1..u-3 of (x/m)^2 and z3+1..u-4 of (x/m)^3 distinct; K >= 7
    def z(p, q):
        j = 1
        while hi_digit(p, q, b, j) == 0:
            j += 1
        return j - 1
    z2, z3 = z(x * x, qs), z(x ** 3, qc)
    seen = set(); u = 3
    # at u the square digits are z2+1..u-3, cube digits z3+1..u-4
    while u < L - 1:
        nu = u + 1
        new = []
        if nu - 3 >= z2 + 1:
            new.append(hi_digit(x * x, qs, b, nu - 3))
        if nu - 4 >= z3 + 1:
            new.append(hi_digit(x ** 3, qc, b, nu - 4))
        bad = any(d in seen for d in new) or (len(new) == 2 and new[0] == new[1])
        if bad:
            break
        seen.update(new); u = nu
    K = max(7, u)
    return J, K

def run_case(h, N, a, Z, eps, stats):
    m = h * N; b = m + 1; W = h * h
    x = Z + a * N
    X = x ** 3
    c = (2 * Z * a + a * a * N) % h
    s = 1 + c * N
    B = (2 * Z * a + a * a * N - c) // h
    psi = 3 * Z * a * a + a ** 3 * N
    e = 3 * a + N * psi
    assert x * x == m * B + s and 0 <= s < m
    assert X == Z + N * e
    u = (-c * pow(s, -1, h)) % h
    if u % 2:
        assert h % 2 == 1
        u += h
    R = 1 + u * N
    assert (R * s) % m == 1
    assert (u * X - (-c * x)) % h == 0 and (-c * x - (a - e)) % h == 0  # (1)
    assert (2 * Z * a + a * a * N) * x == e - a
    P = psi - eps * c * h
    Psi = lambda k: P + h * e * k
    tau = lambda k: Fr(Psi(k) % W, W)
    J0 = lambda k: X * C(k) - eps * B + Psi(k) // W
    sigma = lambda k: Fr(Z * k, m) + Fr(3 * a, h * m) - Fr(eps, m) + Fr(Z, m * m)
    def F(k):
        return Fr(X * (m * m * C(k) + m * k + 1), m * m)
    def zprime(k):
        return frac(F(k) / m + Fr(eps * s, m))
    def A(k, i):
        return frac(Fr(eps * (c * h + a * a), W) - Fr(u * (J0(k) + i), h))
    one = Fr(1)
    # ---- selection (§2) ----
    def pieces_of_arc(S):  # arc [S, S+1/10] in [0,1] coordinates, split at 0
        if S + Fr(1, 10) <= 1:
            return [(S, S + Fr(1, 10))]
        return [(S, one), (Fr(0), S + Fr(1, 10) - 1)]
    def inter(p, side):
        lo = max(p[0], side[0]); hi = min(p[1], side[1])
        return (lo, hi) if hi - lo >= Fr(1, 30) else None
    sel = None
    if (e * u) % h != 0:
        stats['orbit'] += 1
        for nn in range(h):
            k = h * nn
            Lc = one - tau(k)
            if Lc >= Fr(1, 2):
                side, i = (Fr(0), Lc), 0
            else:
                side, i = (Lc, one), 1
            for p in pieces_of_arc(A(k, i)):
                I0 = inter(p, side)
                if I0:
                    sel = (k, i, I0, A(k, i)); break
            if sel: break
        assert sel, ("orbit selection failed", h, N, a, Z, eps)
    else:
        stats['shared'] += 1
        v = e * u // h
        k = ((1 - X * C(u) - v) * pow(a, -1, h)) % h if h > 1 else 0
        assert tau(k + u) == tau(k)
        assert A(k + u, 0) == A(k, 1), "shared arc identity"
        Lc = one - tau(k)
        S = A(k, 1)
        for p in pieces_of_arc(S):
            for side, kk, i in (((Fr(0), Lc), k + u, 0), ((Lc, one), k, 1)):
                I0 = inter(p, side)
                if I0 and sel is None:
                    sel = (kk, i, I0, S)
        assert sel, ("shared selection failed", h, N, a, Z, eps)
    k, i, I0, Ai = sel
    if tau(k) == 0: stats['tau0'] += 1
    if i == 1: stats['i1'] += 1
    # ---- sweep (§3) ----
    k0 = (k - 2) % W + 2 if eps == 1 else -((-k - 1) % W) - 1
    assert (k0 - k) % W == 0
    assert tau(k0) == tau(k) and A(k0, i) == Ai
    t_ = isqrt(2 * m) // W
    while (t_ * W) ** 2 < 2 * m: t_ += 1
    n = t_ + 1
    Kup = isqrt(2 * m) + 1 + 3 * W + 1     # upper bound for K* = sqrt(2m)+3W+1
    Kstar_sq_ok = lambda kk: (abs(kk) - 3 * W - 1) <= 0 or (abs(kk) - 3 * W - 1) ** 2 <= 2 * m
    d_ = Fr(Kup + 12, m)
    I1 = (I0[0] + d_, I0[1] - d_)
    assert I1[1] - I1[0] > Fr(W * W * (n + 2), m)
    hit = None
    for lam in range(n + 1):
        kl = k0 + eps * W * lam
        zp = zprime(kl)
        if I1[0] <= zp <= I1[1]:
            hit = (lam, kl, zp); break
    assert hit, ("no hit", h, N, a, Z, eps)
    lam, kl, zp = hit
    stats['maxlam_frac'] = max(stats['maxlam_frac'], lam / n)
    # (3): the drift formula against direct computation
    kap = Fr(W * k0 + C(W) + 3 * a * h * Z) + Fr(W, m)
    dist = (Fr(W * W * C(lam)) + lam * kap) / m if eps == 1 else (Fr(W * W * lam * (lam + 1), 2) - lam * kap) / m
    assert frac(zprime(k0) + Z * dist) == zp
    if eps == 1:
        assert 0 < kap < 2 * W * W + 1
    else:
        assert -W * W < kap < W * W
    assert Kstar_sq_ok(kl)
    assert (2 <= kl <= -(-m // 10) - 5) if eps == 1 else (-(-(-m // 10)) <= kl <= -1)
    j = J0(kl) + i
    t = tau(kl) - i + sigma(kl)
    assert F(kl) - Fr(eps * x * x, m) == J0(kl) + tau(kl) + sigma(kl)
    assert F(kl) - Fr(eps * x * x, m) == j + t
    assert 0 <= zp + t < 1 and Fr(1, b) <= zp < 1 - Fr(1, b)
    delta = (t + eps * (1 + Fr(2 * a * Z, h))) / m + Fr(eps, m * m)
    assert abs(delta) < Fr(5, m)
    rho = (R * j) % m
    assert frac(Fr(R * j, m)) == frac(zp - A(kl, i) - delta)
    E = -(-m // 10)
    assert 7 <= rho <= m / 10 - 7 or Fr(rho, m) <= Fr(1, 10) - Fr(7, m)
    assert Fr(7, m) <= Fr(rho, m) <= Fr(1, 10) - Fr(7, m)
    # actual digits
    Dk = (b * (X * (m * m * C(kl) + m * kl + 1) % m ** 3)) // m ** 3
    if eps == 1:
        cube = hi_digit(X, m ** 3, b, kl + 1)
        sq = hi_digit(x * x, m * m, b, rho + 1)
        assert 1 <= rho <= E - 4
    else:
        cube = lo_digit(-X, m ** 3, b, -kl - 1)
        sq = lo_digit(x * x, m * m, b, rho - 1)
        assert 3 <= rho <= E - 2
    assert cube == Dk, "cube digit form"
    assert cube == sq, ("collision not present", h, N, a, Z, eps, kl, rho)
    stats['hits'] += 1
    return abs(kl)

def main():
    random.seed(84)
    # cross-check lo_digit against iteration
    for (p, q, bb) in [(5 * 5, 49, 8), (-(5 ** 3), 343, 8), (1234 ** 2, 9999 ** 2, 10000), (-(1234 ** 3), 9999 ** 3, 10000)]:
        it = lo_digits_iter(p, q, bb, 60)
        for kap in range(2, 60):
            assert lo_digit(p, q, bb, kap) == it[kap], (p, q, bb, kap)
    stats = dict(orbit=0, shared=0, tau0=0, i1=0, hits=0, maxlam_frac=0.0, units=0, ends_ok=0)
    hs = list(range(2, 13)) + [15, 16, 18, 24, 30]
    for h in hs:
        W = h * h
        bound = 2048 * (W + 2) ** 2
        N0 = -(-bound // h)
        Ns = [N0, N0 + 1, N0 + 2, N0 + 3] + [N0 + random.randrange(1, h ** 3 + 1) for _ in range(4)]
        if h <= 9:
            Ns += [N0 * 7 + random.randrange(h ** 3), N0 * 50 + random.randrange(h ** 3)]
        if h <= 5:
            Ns += [N0 + r for r in range(4, 4 + min(h ** 3, 40))]
        worstk = 0; worstend = Fr(0)
        for N in Ns:
            m = h * N
            for a in range(1, h):
                if gcd(a, h) != 1: continue
                for Z in (1, -1):
                    x = Z + a * N
                    if gcd(x, m) != 1: continue
                    stats['units'] += 1
                    for eps in (1, -1):
                        kk = run_case(h, N, a, Z, eps, stats)
                        worstk = max(worstk, kk)
                    if h <= 12 or N == N0:
                        J, K = ends(x, m)
                        E = -(-m // 10)
                        assert J < E and K < E, ("LONG END", h, N, a, Z, J, K)
                        stats['ends_ok'] += 1
                        worstend = max(worstend, Fr(max(J, K), m))
        print(f"h={h}: {len(Ns)} N values from N0={N0} (m0={h*N0}); max |k| at hit {worstk}; "
              f"longest exact end / m = {float(worstend):.3e}", flush=True)
    print(stats)

main()
