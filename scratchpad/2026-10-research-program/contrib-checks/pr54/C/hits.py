"""Referee C, PR 54, section 5: periodic transfer and exact hits.
(1) re-evaluates each class certificate (from table.py's search at i0 in 58..63) exactly at every i in 58..300;
(2) for i in a test set, builds the hit by the section-5 hitting argument from the class certificate and
    verifies the digit equality with direct modular powers of b;
(3) independent of certificates: random cube positions k, direct test whether D(k) is a square label.
(0) index convention check on a small real base (actual n^2, n^3 digits).
"""
from fractions import Fraction as Fr
from math import gcd, floor, isqrt
import random, sys
from table import shapes, certs, case_data, zval, C2, R, L48, W, frac

def cube_digit(m, X, k):
    b = m + 1; M3 = m ** 3
    return b * (X * pow(b, k, M3) % M3) // M3

def square_digit(m, x, p, lam):
    b = m + 1; M2 = m * m
    v = (-x * x * pow(b, -p - 1, M2)) % M2 if lam < 0 else (x * x * pow(b, p - 1, M2)) % M2
    return b * v // M2

def solve_p(m, s, B, N, lam, g):
    """p in [0, m/g) with N_p = N, or None."""
    rhs = (N + B + 1) if lam < 0 else (N - B)
    if rhs % g:
        return None
    mg = m // g
    t = (rhs // g) * pow(s // g, -1, mg) % mg     # t = p+1 (low) or p-1 (high) mod m/g
    p = (t - 1) % mg if lam < 0 else (t + 1) % mg
    return p

def E_of(m):
    return -(-888 * m // 10000)

def cube_range(m, lam):
    E = E_of(m)
    return (-E, -1) if lam < 0 else (2, E - 5)

def label_hit(m, x, lam, k):
    """direct: is D(k) a square label at a tested square position? returns p or None"""
    g = gcd(x * x, m)
    B, s = divmod(x * x, m)
    E = E_of(m)
    D = cube_digit(m, x ** 3, k)
    for N, a in ((D, 0), (D - 1, 1)):
        if not (0 <= N < m):
            continue
        carry = (N >= s) if lam < 0 else (N >= m - s)
        if int(carry) != a:
            continue
        p = solve_p(m, s, B, N, lam, g)
        if p is None or not (2 <= p <= E - 3):
            continue
        assert square_digit(m, x, p, lam) == D
        return p
    return None

def cert_hit(al, e, lam, i, cert):
    kap, k0, a0, c0, sh, p0, lo, hi = cert
    m, g, gl, x, B, r0, off, cut = case_data(al, e, lam, i)
    s = m * r0 + g
    X = x ** 3
    z = zval(al, e, g, m, k0, kap)
    # certificate must hold at this i too (periodicity)
    assert (off + g * p0 + a0 - floor(z) - c0) % gl == 0
    mid = (lo + hi) / 2
    kstart = kap * m + k0 + 2 * lam * R
    assert kstart.denominator == 1
    kstart = int(kstart)
    def F(k):
        return X * C2(k) + Fr(X * k, m) + Fr(X, m * m)
    def eps(k):
        return Fr(e ** 3 * (k - kap * m) + 3 * al * g, m) + Fr(e ** 3, m * m)
    A0 = F(kstart) - eps(kstart) - frac(z)
    assert A0.denominator == 1 and (A0 - floor(z)) % gl == 0
    A0 = int(A0)
    d0 = lam * k0 + 2 * R
    lamR = lam * R
    c2 = lamR * (lamR - 1) // 2
    t3 = 3 * al * g * R * lam
    assert t3.denominator == 1
    t3 = int(t3)
    def lift(j):
        return A0 + e ** 3 * (R * d0 * j + R * R * j * (j - 1) // 2 + j * c2) + t3 * j
    # check lift == A(k_j) mod m and increment bounds at a few j
    J = 2 * isqrt(m) // R
    for j in (0, 1, 2, J // 2, J - 1):
        kj = kstart + lamR * j
        Aj = F(kj) - eps(kj) - frac(z)
        assert Aj.denominator == 1 and (int(Aj) - lift(j)) % m == 0
        inc = lift(j + 1) - lift(j)
        assert (inc > 0) == (e > 0) and abs(inc) < 32 * R * isqrt(m) + 1 and 1000 * 32 * R * (isqrt(m) + 1) < m
    assert abs(lift(J) - lift(0)) > m
    T = mid * m
    if e > 0:
        T += m * ((A0 - T) // m + 1)
        lo_j, hi_j = 0, J
        assert lift(hi_j) >= T
        while hi_j - lo_j > 1:
            md = (lo_j + hi_j) // 2
            if lift(md) >= T: hi_j = md
            else: lo_j = md
    else:
        T += m * ((A0 - T) // m)
        if T >= A0: T -= m
        lo_j, hi_j = 0, J
        assert lift(hi_j) <= T
        while hi_j - lo_j > 1:
            md = (lo_j + hi_j) // 2
            if lift(md) <= T: hi_j = md
            else: lo_j = md
    j = hi_j
    w = lift(j) % m
    assert abs(Fr(w, m) - mid) <= Fr(1, 1000)
    k = kstart + lamR * j
    a, bnd = cube_range(m, lam)
    assert a <= k <= bnd
    D = cube_digit(m, X, k)
    assert D == w + c0, (al, e, lam, i)
    N = D - a0
    p = solve_p(m, s, B, N, lam, g)
    E = E_of(m)
    assert p is not None and 2 <= p <= E - 3 and p % L48 == p0
    carry = (N >= s) if lam < 0 else (N >= m - s)
    assert int(carry) == a0
    assert square_digit(m, x, p, lam) == D
    # margins to the four boundaries
    return min(Fr(w, m) - lo, hi - Fr(w, m))

def index_check():
    """actual digits of n^2, n^3 for a small two-run n against the end formulas"""
    m = 288; b = m + 1; Lr = -(-b // 5)
    out = []
    for a, c, u in ((5, 7, 30), (283, 101, 25), (96, 191, 33)):
        v = Lr - u
        n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
        def digits(t):
            d = []
            while t: d.append(t % b); t //= b
            return d
        s2, s3 = digits(n * n) + [0] * 10, digits(n ** 3) + [0] * 10
        # low ends: x = c
        lowsq = all(s2[p] == square_digit(m, c, p, -1) for p in range(0, v))
        lowcu = all(s3[-k - 1] == cube_digit(m, c ** 3, k) for k in range(-v, 0))
        # high ends: x = a; find offsets
        hs = [o for o in range(-3, 4) if all(s2[2 * Lr - p + o] == square_digit(m, a, p, 1) for p in range(2, u - 2))]
        hc = [o for o in range(-3, 4) if all(s3[3 * Lr - k - 1 + o] == cube_digit(m, a ** 3, k) for k in range(2, u - 4))]
        out.append((a, c, u, v, len(s2), len(s3), lowsq, lowcu, hs, hc))
    return out

def main():
    mode = sys.argv[1]
    if mode == "index":
        for r in index_check(): print(r)
        return
    sh = shapes()
    base = {}
    for al, e, q, h in sh:
        for lam in (-1, 1):
            for i0 in range(58, 64):
                cl = certs(al, e, lam, i0, 13, (Fr(0),)) or certs(al, e, lam, i0, 13, (Fr(lam, 16),))
                assert cl
                base[(al, e, lam, i0)] = cl[0]
    print("base certificates", len(base), flush=True)
    if mode == "period":
        # re-evaluate each class certificate exactly at i = 58..300
        bad = 0
        for (al, e, lam, i0), cert in base.items():
            kap, k0, a0, c0, shf, p0, lo, hi = cert
            for i in range(i0, 301, 6):
                m, g, gl, x, B, r0, off, cut = case_data(al, e, lam, i)
                z = zval(al, e, g, m, k0, kap)
                ok = (off + g * p0 + a0 - floor(z) - c0) % gl == 0
                start = frac(r0 * (p0 - lam) + lam * al * al)
                pz = frac(z)
                lo2 = max(Fr(0), start - shf, cut if a0 else Fr(0), (1 - pz) if c0 else Fr(0))
                hi2 = min(Fr(1), start - shf + W * g, Fr(1) if a0 else cut, Fr(1) if c0 else 1 - pz)
                if not ok or (lo2, hi2) != (lo, hi):
                    bad += 1
                    print("PERIOD FAIL", al, e, lam, i0, i, ok, float(lo2), float(hi2))
        print("period check done, failures:", bad)
    elif mode == "hits":
        tests = list(range(58, 70)) + list(range(100, 106)) + list(range(1000, 1006))
        minmargin = Fr(1); n = 0
        for (al, e, lam, i0), cert in base.items():
            for i in tests:
                if (i - i0) % 6: continue
                mg = cert_hit(al, e, lam, i, cert)
                minmargin = min(minmargin, mg); n += 1
        print("certificate hits verified:", n, "min margin of w/m to interval ends", float(minmargin))
    elif mode == "random":
        rng = random.Random(54)
        tests = list(range(58, 70)) + list(range(100, 106))
        worst = 0; n = 0; fails = []
        for al, e, q, h in sh:
            for lam in (-1, 1):
                for i in tests:
                    m = 9 * 2 ** i
                    x = int(al * m + e)
                    a, bnd = cube_range(m, lam)
                    for t in range(1, 3001):
                        k = rng.randint(a, bnd)
                        if label_hit(m, x, lam, k) is not None:
                            break
                    else:
                        fails.append((al, e, lam, i)); t = None
                    n += 1
                    if t: worst = max(worst, t)
        print("random search cases", n, "no hit within 3000 samples:", fails, "max samples to first hit", worst)

if __name__ == "__main__":
    main()
