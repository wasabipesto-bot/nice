# Reading C: test Lemma 4 (placement) + Lemma 3 (criterion) against definitional digits.
# usage: python3 lem34.py M [maxdigits]
import sys
from fractions import Fraction as Fr

def frac(z): return z - (z.numerator // z.denominator)

def digits_real(Z, den, b, n):          # first n digits after the point of Z/den in base b
    out = []; c = Z % den
    for _ in range(n):
        c *= b; out.append(c // den); c %= den
    return out

def digits_badic(R, den, b, n):         # digits 0..n-1 of R/den as b-adic integer
    mod = b**n
    Y = R * pow(den, -1, mod) % mod
    out = []
    for _ in range(n):
        Y, d = divmod(Y, b); out.append(d)
    return out

def run(M, maxd=10**9):
    m = 3 * M; b = m + 1; L = -(-b // 5); U = -(-39 * M // 100)
    a = (3 * U - M - 30) // 36; N = (U - 3) // 2
    H3 = Fr(6 * a, M); dl = Fr(4, 3 * M); rho = Fr(b, m)
    assert 8 <= U <= L - 1 and a >= 1
    digs = [(xp, t) for xp in range(1, M) for t in (1, -1) if (3 * xp**3 - t) % M == 0]
    tot_sol = 0
    for (xp, t) in digs[:maxd]:
        x = 3 * xp; X = x**3; x2 = x * x
        q, s = divmod(x2, m); r = s // 3; a0, be = divmod(m * m - x2, m)
        P = (X - 9 * t) // m; assert (X - 9 * t) % m == 0 and P % 3 == 0; Pp = P // 3
        assert (r**3 - 3) % M == 0
        # definitional digits
        Sh = digits_real(x2, m * m, b, U + 2); Ch = digits_real(X, m**3, b, U + 2)
        sl = digits_badic(x2, m * m, b, U + 2); ql = digits_badic(-X, m**3, b, U + 2)
        def cube_digit(k): return Ch[k] if k >= 0 else ql[-k - 1]
        for end in ("high", "low"):
            thS = Fr(q) + Fr(s, m) if end == "high" else Fr(a0) + Fr(be, m)
            if end == "high": klo, khi, plo, phi = 2, U - 5, 1, U - 4
            else: klo, khi, plo, phi = -U, -4, 3, U
            sq_digit = (lambda p: Sh[p]) if end == "high" else (lambda p: sl[p - 1])
            # Corollary 1 closed forms vs definition, on the whole window
            F = lambda k: X * Fr(k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
            Sp = lambda p: thS + 3 * r * p
            fl = lambda z: z.numerator // z.denominator
            for k in range(klo, khi + 1): assert fl(rho * F(k)) % b == cube_digit(k), ("F", end, k)
            for p in range(plo, phi + 1): assert fl(rho * Sp(p)) % b == sq_digit(p), ("S", end, p)
            h = lambda k: Fr(X, m * m) + Fr(9 * t * k, m) - thS
            Q = lambda k: (X // 3) * (k * (k - 1) // 2) + Pp * k
            # Lemma 4: choose K, n, sigma
            found = None
            for K in range(klo + 2 * a, khi - 2 * a + 1):
                hk = h(K)
                for n in range(fl(hk / 3) - 1, fl(hk / 3) + 2):
                    for sg in (1, -1):
                        D = sg * (hk - 3 * n)
                        if H3 <= D <= 1 - 2 * H3 - dl: found = (K, n, sg, D); break
                    if found: break
                if found: break
            assert found, ("no K", M, xp, end)
            K, n, sg, DK = found
            eta = rho * thS
            Y = None
            for Yc in range(M):
                y0 = frac(eta + Fr(Yc, M))
                if (sg == 1 and H3 <= y0 < H3 + Fr(1, M)) or (sg == -1 and 1 - H3 - Fr(1, M) <= y0 < 1 - H3):
                    Y = Yc; break
            assert Y is not None
            p0 = (plo + phi) // 2; assert plo <= p0 - (N - 1) and p0 + (N - 1) <= phi
            # (iii) on every point of S
            for u in range(-2 * a, 2 * a + 1):
                hu = h(K + u)
                for v in range(-6 * a, 6 * a + 1):
                    if abs(3 * t * u + v) > 6 * a: continue
                    y = frac(eta + Fr(Y + v, M))
                    val = y + rho * (hu - 3 * n)
                    assert 0 <= val < 1, ("iii", M, xp, end, u, v)
            # all solutions of (2) in the supports: digits equal
            rinv = pow(r, -1, M); nsol = 0
            for u in range(-2 * a, 2 * a + 1):
                k = K + u
                v = (Q(k) + n - Y) % M
                if v > M // 2: v -= M
                if abs(v) > 6 * a or abs(3 * t * u + v) > 6 * a: continue
                pr = rinv * (Y + v) % M
                w = (pr - p0) % M
                if w > M // 2: w -= M
                if abs(w) > N - 1: continue
                p = p0 + w
                assert cube_digit(k) == sq_digit(p), ("equal", M, xp, end, k, p)
                nsol += 1
            tot_sol += nsol
            print(M, xp, t, end, "K", K, "n", n, "sigma", sg, "a", a, "sols", nsol, flush=True)
    print("DONE", M, "digits", len(digs[:maxd]), "solutions checked", tot_sol)

for arg in sys.argv[1:]:
    run(int(arg))
