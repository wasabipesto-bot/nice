#!/usr/bin/env python3
"""Round 11 design, exact tests of the frozen statements that carry index conventions.

Exact rational/integer arithmetic only (fractions, big integers). Definitions copied from the package:
  digit m u        = floor((m+1) * fract(u))                               (Lumen/Address.lean)
  square m x e a   = digit m (x^2 (e + m a) / m^2)
  phase m x k      = x^3 k(k-1)/2 + x^3 k/m + x^3/m^2                      (Lumen/Labels.lean)
  cubeCoef a c u v f = coefficient of z^f in (a z^(u+v) + (c-a) z^v - c)^3 (R8S/R8SDefs.lean)
  Fcut m a c u v cut k = X/m^2 + (W-(k+1)X)/m + sum_{f>cut} Y_f (f-k-1)(f-k-2)/2   (R11Defs.lean)
  cut7 u v = u+v+v+max(u,v);  X1 = 3ac^2-2c^3;  X7 = 3a^2c-2a^3

Tests:
  A  arc_hit      (R11Layer C3): the square formula with (c1, rho, sigma) and the hit implication
  B  mid7_digit   (R11Layer M1) and round 8's mid_cube_digit (control of the harness), mid_quad (M1b)
  C  cross_windows (R11Layer M2): the address maps of the four end windows onto digits of n^2, n^3
  D  wallW        (R11Layer E5): a repeated cube label in every window of P+4qd+... consecutive integers
Run: python3 -I t_exact.py [seed]
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd, floor

seed = int(sys.argv[1]) if len(sys.argv) > 1 else 11
rnd = random.Random(seed)


def digit(m, u):
    fr = u - floor(u)
    return floor((m + 1) * fr)


def square(m, x, e, a):
    return digit(m, Fr(x * x * (e + m * a), m * m))


def phase(m, x, k):
    return Fr(x ** 3 * (k * (k - 1) // 2)) + Fr(x ** 3 * k, m) + Fr(x ** 3, m * m)


def cube_label(m, x, k):
    return digit(m, phase(m, x, k) / m)


# ---------------------------------------------------------------- A: arc_hit
def sq_params(P, ys, es):
    """(c1, rho, sigma) of the statement = (arcC, arcRho, arcSig) of R11Defs.lean, verbatim: arcB = B (high) or
    -B - 1 (low) with B = ys^2 / (2P) (natural division), c1 = arcB / 4 and rho = arcB % 4 (floor division and
    non-negative remainder, as Lean's integer / and % by 4), sigma = N - ys^2 % N (high) or ys^2 % N (low).
    From the general square formulas (e4_sqgen_hi / e4_sqgen_lo)."""
    N = 2 * P
    Bq, s1 = divmod(ys * ys, N)          # x^2 = 4 ys^2 = B m + s, m = 4N, s = 4 s1, B = floor(ys^2/N)
    if es == 1:                          # high: N_a = (B + a s) mod m, indicator m <= N_a + s
        c1, rho = divmod(Bq, 4)
        sigma = N - s1
    else:                                # low: N_a = (a s - B - 1) mod m, indicator s <= N_a
        c1, rho = divmod(-Bq - 1, 4)
        sigma = s1
    return c1, rho, sigma


def test_A(trials=700):
    nsq = nhit = nedge = 0
    for _ in range(trials):
        P = rnd.choice([3, 5, 7, 9, 11, 13, 15, 17, 23, 29, 31, 37, 41, 55, 101])
        m = 8 * P
        N = 2 * P
        ys = rnd.randrange(1, 4 * P, 2)
        es = rnd.choice([1, -1])
        c1, rho, sigma = sq_params(P, ys, es)
        assert 0 <= rho < 4 and 1 <= sigma <= N - 1, (P, ys, es, rho, sigma)
        for a in range(-6, 3 * N + 6, 7):
            u = (c1 + a * ys * ys) % N
            assert square(m, 2 * ys, es, a) == 4 * u + rho + (1 if sigma <= u else 0), ("square", P, ys, es, a)
            nsq += 1
        # the hit implication; y arbitrary, (h, v0) any split of 2 y^3 = 4 P h + v0
        y = rnd.randrange(0, 4 * P)
        v0 = rnd.choice([2, -2, 6, -6, 0, 4, 10, -14])
        if (2 * y ** 3 - v0) % (4 * P) != 0:
            # make it a relation by adjusting v0 to the true residue plus a multiple of 4P
            v0 = (2 * y ** 3) % (4 * P) - 4 * P * rnd.choice([0, 1])
        h = (2 * y ** 3 - v0) // (4 * P)
        assert 2 * y ** 3 == 4 * P * h + v0
        for _ in range(60):
            k0 = rnd.randrange(-3 * P, 3 * P)
            n = rnd.randrange(-P, P)
            k = k0 + 2 * n
            # choose C0 so that delta is small (the consumer's choice), with some slack beyond the hypothesis
            base = 8 * P * y ** 3 * k0 + y ** 3 - 8 * P * P * (rho + 1) + 4 * P * sigma + 8 * P * v0 * n
            C0 = round(Fr(base, 32 * P * P)) + rnd.choice([0, 0, 0, 1, -1])
            delta = base - 32 * P * P * C0
            Qv = y ** 3 * (k * (k - 1)) + h * n + C0
            z = Qv % N
            zt = z + (0 if sigma <= z else N)
            hyp = abs(delta) <= 16 * P * P and 16 * P <= 4 * P * (zt - sigma) + delta <= 8 * P * P - 16 * P
            if not hyp:
                continue
            # an address a with Qv = c1 + a ys^2 (mod N): ys^2 is a unit mod N iff gcd(ys, P) = 1
            if gcd(ys, N) != 1:
                continue
            a = ((Qv - c1) * pow(ys * ys, -1, N)) % N + N * rnd.randrange(-2, 3)
            assert (Qv - c1 - a * ys * ys) % N == 0
            lhs = cube_label(m, 2 * y, k)
            rhs = square(m, 2 * ys, es, a)
            assert lhs == rhs, ("hit", P, y, ys, es, k0, n, C0, a, lhs, rhs)
            nhit += 1
            if z in (0, 1, N - 2, N - 1):
                nedge += 1
    print(f"A arc_hit: square formula {nsq} addresses, hit implication {nhit} instances "
          f"({nedge} at the edge residues z in {{0, 1, N-2, N-1}}): all equal")


# ---------------------------------------------------------------- B: mid7_digit, mid_cube_digit, mid_quad
def cube_coefs(a, c, u, v):
    """coefficients Y_f of (a z^(u+v) + (c-a) z^v - c)^3 as a dict f -> Y_f"""
    base = {u + v: a, v: c - a, 0: -c}
    out = {0: 1}
    for _ in range(3):
        new = {}
        for e1, c1 in out.items():
            for e2, c2 in base.items():
                new[e1 + e2] = new.get(e1 + e2, 0) + c1 * c2
        out = new
    return out


def Fcut(m, Y, cut, k):
    fs = [f for f in Y if f > cut]
    X = sum(Y[f] for f in fs)
    W = sum(f * Y[f] for f in fs)
    return Fr(X, m * m) + Fr(W - (k + 1) * X, m) + sum(Fr(Y[f] * (f - k - 1) * (f - k - 2), 2) for f in fs), X


def dig(b, n, i):
    return (n // b ** i) % b


def test_B(trials=600):
    n1 = n7 = nq = 0
    for _ in range(trials):
        m = rnd.randrange(8, 60)
        b = m + 1
        u = rnd.randrange(1, 14)
        v = rnd.randrange(1, 14)
        a = rnd.randrange(1, m)
        c = rnd.randrange(1, m)
        n = sum(c * b ** i for i in range(v)) + sum(a * b ** (v + i) for i in range(u))
        Y = cube_coefs(a, c, u, v)
        X1 = 3 * a * c * c - 2 * c ** 3
        X7 = 3 * a * a * c - 2 * a ** 3
        c7 = u + v + v + max(u, v)
        for cut, X in ((v, X1), (c7, X7)):
            _, Xs = Fcut(m, Y, cut, 0)
            assert Xs == X, ("X of the segment", a, c, u, v, cut, Xs, X)
            if X % m == 0:
                continue
            for kn in range(cut + 4, cut + min(u, v)):
                F, _ = Fcut(m, Y, cut, kn)
                assert digit(m, F / m) == dig(b, n ** 3, kn), ("mid digit", m, a, c, u, v, cut, kn)
                if cut == v:
                    n1 += 1
                else:
                    n7 += 1
        # mid_quad for even digits: F(k) = X C(k,2) + (-X/m + 8 c1) k + gamma, c1 an integer
        if a % 2 == 0 and c % 2 == 0:
            for cut, X in ((v, X1), (c7, X7)):
                F0, _ = Fcut(m, Y, cut, 0)
                F1, _ = Fcut(m, Y, cut, 1)
                beta = F1 - F0                       # X*0 + beta
                c1 = (beta + Fr(X, m)) / 8
                assert c1.denominator == 1, ("c1 integer", a, c, u, v, cut, c1)
                for k in range(-5, 40, 3):
                    Fk, _ = Fcut(m, Y, cut, k)
                    assert Fk == X * Fr(k * (k - 1), 2) + beta * k + F0
                    nq += 1
    print(f"B mid_cube_digit (control, cut v): {n1} digits; mid7_digit (cut7): {n7} digits; "
          f"mid_quad: {nq} values: all equal")


# ---------------------------------------------------------------- C: cross_windows address maps
def test_C(trials=300):
    cnt = [0, 0, 0, 0]
    for _ in range(trials):
        m = rnd.randrange(16, 90)
        b = m + 1
        u = rnd.randrange(8, 20)
        v = rnd.randrange(8, 20)
        L = u + v
        a = rnd.randrange(1, m)
        c = rnd.randrange(1, m)
        if a == c:
            continue
        n = sum(c * b ** i for i in range(v)) + sum(a * b ** (v + i) for i in range(u))
        n2, n3 = n * n, n ** 3
        # high squares of a: addresses A = 1..u-4 (eps = 1): digit of n^2 at position 2L - 1 - A  (fracDig j = A + lead)
        # we only assert that each label IS a digit of n^2 at a position >= L + v + 3 (the top run), all distinct positions
        top2 = {}
        for pos in range(L + v + 3, 2 * L):
            top2.setdefault(dig(b, n2, pos), []).append(pos)
        for A in range(1, u - 4 + 1):
            y = square(m, a, 1, A)
            assert y in top2, ("high square not a top digit of n^2", m, a, c, u, v, A)
            cnt[0] += 1
        low2 = {dig(b, n2, pos) for pos in range(0, v)}
        for A in range(3, v - 2 + 1):
            assert square(m, c, -1, A) in low2, ("low square", m, a, c, u, v, A)
            cnt[1] += 1
        low3 = [dig(b, n3, pos) for pos in range(0, v)]
        for k in range(-v, 0):
            assert cube_label(m, c, k) == low3[-k - 1], ("low cube", m, a, c, u, v, k)
            cnt[2] += 1
        top3 = {dig(b, n3, pos) for pos in range(2 * L + v + 4, 3 * L)}
        for k in range(2, u - 5 + 1):
            assert cube_label(m, a, k) in top3, ("high cube", m, a, c, u, v, k)
            cnt[3] += 1
    print(f"C cross_windows address maps: high squares {cnt[0]}, low squares {cnt[1]}, low cubes {cnt[2]}, "
          f"high cubes {cnt[3]}: every label is a digit of n^2 resp. n^3 in the stated run")


# ---------------------------------------------------------------- D: wallW
def test_D(trials=400):
    done = 0
    worst = 0
    npts = nsecond = 0
    while done < trials:
        d = rnd.choice([1, 2, 3, 4, 8, 8, 8, 9, 12])
        P = rnd.choice([101, 131, 211, 307, 401, 503, 601, 809, 1009, 1511, 2003])
        m = d * P
        x = rnd.randrange(1, m)
        q = rnd.randrange(1, 7)
        if q * d < 4:
            continue
        tau = (q * x ** 3) % m
        if tau > m // 2:
            tau -= m
        if tau == 0 or 6 * abs(tau) * q * d * d > m:
            # construct a digit with a small residue instead: search a few x
            ok = False
            for _ in range(400):
                x = rnd.randrange(1, m)
                tau = (q * x ** 3) % m
                if tau > m // 2:
                    tau -= m
                if tau != 0 and 6 * abs(tau) * q * d * d <= m:
                    ok = True
                    break
            if not ok:
                continue
        zeta = (q * x ** 3 - tau) // m
        assert q * x ** 3 == m * zeta + tau
        # Lemma W, the sharp form: at every wall point k1 (P | tau (2 k1 + 2qd - 1) + 2 zeta),
        # D(k1) = D(k1 + 2qd) or D(k1 - qd) = D(k1 + 3qd).  Every P consecutive integers contain one wall point,
        # so P + 4qd consecutive integers contain k1 - qd, ..., k1 + 3qd: the frozen statement follows from the
        # injectivity of the cube labels on E - 6 consecutive positions (round 10's e2_cube_inj).
        k0 = rnd.randrange(-3 * P, 3 * P)
        walls = [k for k in range(k0, k0 + 3 * P) if (tau * (2 * k + 2 * q * d - 1) + 2 * zeta) % P == 0]
        assert len(walls) == 3, ("one wall point per P consecutive integers", d, P, x, q, tau, len(walls))
        for k1 in walls:
            first = cube_label(m, x, k1) == cube_label(m, x, k1 + 2 * q * d)
            second = cube_label(m, x, k1 - q * d) == cube_label(m, x, k1 + 3 * q * d)
            assert first or second, ("wallW: neither pair collides", d, P, x, q, tau, k1)
            npts += 1
            if not first:
                nsecond += 1
        done += 1
        worst = max(worst, Fr(6 * abs(tau) * q * d * d, m))
    print(f"D wallW: {done} digits with the hypotheses (largest 6|tau|qd^2/m = {float(worst):.3f}), {npts} wall "
          f"points: the first pair collides at {npts - nsecond}, only the second at {nsecond}, neither at 0")


if __name__ == "__main__":
    test_A()
    test_B()
    test_C()
    test_D()
    print("t_exact: all tests passed, seed", seed)
