#!/usr/bin/env python3
"""blueprint_check.py: exact and numerical tests of every statement and constant of
F12/BLUEPRINT-F12.md (conjecture 12 for prime b - 1, b >= 2^24).  Python 3 standard library only.

Run (eventeo):  nice -n 10 python3 -I blueprint_check.py [section letters] > blueprint_check.out
Sections: A digit lemma, B powers of b, C bridge on real two-run numbers, D digit forms,
E special digits, F minorant polynomial, G Gauss bound, H median split, I half-sample lemma,
J certificate on real ends, K constants at the extreme parameters, L endgame arithmetic,
M collisions at full scale (first prime b - 1 with b >= 2^24).
Every section prints the number of instances tested and the number of failures; the last line is
the total number of failures.
"""
import sys, math, cmath, random
from fractions import Fraction as Fr

random.seed(20261214)
FAIL = 0
def report(name, n, bad, extra=""):
    global FAIL
    FAIL += bad
    print(f"[{name}] instances {n}, failures {bad} {extra}", flush=True)

# ----------------------------------------------------------------------------------------------
# definitions, exactly as in the Lean skeleton (F12/Defs.lean)
# ----------------------------------------------------------------------------------------------
def dig(b, N, i): return N // b ** i % b
def digits(b, N):
    out = []
    while N > 0:
        out.append(N % b); N //= b
    return out
def tworun(b, a, c, u, v):
    """Nat.ofDigits b (replicate v c ++ replicate u a)"""
    return sum(c * b ** t for t in range(v)) + sum(a * b ** (v + t) for t in range(u))
def sqHi(b, x, k):
    m = b - 1; return b * ((x * x * (1 + k * m)) % (m * m)) // (m * m)
def sqLo(b, x, i):
    m = b - 1; return b * ((x * x * (i * m + (m - 1))) % (m * m)) // (m * m)
def cubeNum(m, x, k):                       # k any integer; k(k-1)/2 is exact
    return x ** 3 * (m * m * (k * (k - 1) // 2) + m * k + 1)
def cubeDig(b, x, k):
    m = b - 1; return b * (cubeNum(m, x, k) % m ** 3) // m ** 3
def Tof(b): return (b - 50) // 20
def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
def ee(t): return cmath.exp(2j * math.pi * t)

# minorant polynomial: ct(b,h) = ((2b - h) + sin(pi h/b)/sin(pi/b)) / (4 b^2), 0 <= h <= 2b - 1
def ct(b, h): return ((2 * b - h) + math.sin(math.pi * h / b) / math.sin(math.pi / b)) / (4 * b * b)
def Psi(b, theta):
    return ct(b, 0) + 2 * sum(ct(b, h) * math.cos(2 * math.pi * h * theta) for h in range(1, 2 * b - 1))
def Psi_closed(b, theta):
    x = math.cos(2 * math.pi * theta); y = math.cos(math.pi / b)
    return (1 - math.cos(4 * math.pi * b * theta)) * (1 - y) / (4 * b * b * (1 - x) * (x - y))

SECT = sys.argv[1] if len(sys.argv) > 1 else "ABCDEFGHIJKLM"

# ----------------------------------------------------------------------------------------------
if "A" in SECT:
    # dig_of_approx: 2 <= b, 0 < Q, not Q | b*Z, Q*N < Z*b^(i+1) + b^i, Z*b^(i+1) < Q*N + b^i
    #   ==>  N / b^i % b = b * (Z % Q) / Q
    n = bad = 0
    for _ in range(200000):
        b = random.randint(2, 30); Q = random.randint(1, 400); i = random.randint(0, 6)
        Z = random.randint(0, 5000)
        if (b * Z) % Q == 0: continue
        # all N with |Q N - Z b^(i+1)| < b^i
        lo = (Z * b ** (i + 1) - b ** i) // Q + 1; hi = (Z * b ** (i + 1) + b ** i - 1) // Q
        for N in range(max(lo, 0), hi + 1):
            if not (Q * N < Z * b ** (i + 1) + b ** i and Z * b ** (i + 1) < Q * N + b ** i): continue
            n += 1
            if dig(b, N, i) != b * (Z % Q) // Q: bad += 1
    report("A1 dig_of_approx", n, bad)
    # the hypothesis "not Q | b Z" is needed: count instances where it fails and the conclusion fails
    n = bad = 0
    for _ in range(20000):
        b = random.randint(2, 12); Q = random.randint(1, 60); i = random.randint(0, 4)
        Z = random.randint(0, 500)
        if (b * Z) % Q != 0: continue
        lo = (Z * b ** (i + 1) - b ** i) // Q + 1; hi = (Z * b ** (i + 1) + b ** i - 1) // Q
        for N in range(max(lo, 0), hi + 1):
            if not (Q * N < Z * b ** (i + 1) + b ** i and Z * b ** (i + 1) < Q * N + b ** i): continue
            n += 1
            if dig(b, N, i) != b * (Z % Q) // Q: bad += 1
    print(f"   (A1 control: with Q | bZ the conclusion fails in {bad} of {n} instances: hypothesis needed)")

# ----------------------------------------------------------------------------------------------
if "B" in SECT:
    n = bad = 0
    for m in range(1, 60):
        b = m + 1
        for k in range(0, 80):
            n += 1
            # pow_b_mod_sq : b^k = 1 + k m (mod m^2);  pow_b_mod_cube : b^k = 1 + k m + C(k,2) m^2 (mod m^3)
            if (b ** k - (1 + k * m)) % (m * m) != 0: bad += 1
            if (b ** k - (1 + k * m + (k * (k - 1) // 2) * m * m)) % m ** 3 != 0: bad += 1
            # inverses: b^k * (k m - 1) = -1 (mod m^2);  b^k * (m^2 C(k+1,2) - k m + 1) = 1 (mod m^3)
            if (b ** k * (k * m - 1) + 1) % (m * m) != 0: bad += 1
            if (b ** k * (m * m * (k * (k + 1) // 2) - k * m + 1) - 1) % m ** 3 != 0: bad += 1
            # cubeNum at negative argument: cubeNum m x (-k) = x^3 (m^2 C(k+1,2) - k m + 1)
            if cubeNum(m, 1, -k) != m * m * (k * (k + 1) // 2) - k * m + 1: bad += 1
    report("B powers of b modulo m^2, m^3", n, bad)

# ----------------------------------------------------------------------------------------------
if "C" in SECT:
    # the bridge on real two-run numbers, every base 3..26, every a, c, runs up to 9+9; plus larger sparse
    n = bad = 0; out = {"hs": 0, "hc": 0, "ls": 0, "lc": 0}; outbad = dict(out)
    lenbad = 0; valbad = 0
    def test(b, a, c, u, v):
        global n, bad, lenbad, valbad
        m = b - 1; L = u + v; N = tworun(b, a, c, u, v)
        # tworun_val: m * N + (a - c) * b^v + c = a * b^L  (integers)
        if m * N + (a - c) * b ** v + c != a * b ** L: valbad += 1
        if digits(b, N) != [c] * v + [a] * u: valbad += 1
        N2, N3 = N * N, N ** 3
        l2, l3 = len(digits(b, N2)), len(digits(b, N3))
        if not (2 * L - 1 <= l2 <= 2 * L and 3 * L - 2 <= l3 <= 3 * L): lenbad += 1
        if not (b ** (L - 1) <= N < b ** L): lenbad += 1
        if 1 <= a <= m - 1:
            for k in range(0, u + 2):
                ok = dig(b, N2, 2 * L - 1 - k) == sqHi(b, a, k) if 2 * L - 1 - k >= 0 else True
                if k + 4 <= u:
                    n += 1; bad += (not ok)
                else:
                    out["hs"] += 1; outbad["hs"] += (not ok)
                ok = dig(b, N3, 3 * L - 1 - k) == cubeDig(b, a, k) if 3 * L - 1 - k >= 0 else True
                if k + 5 <= u:
                    n += 1; bad += (not ok)
                else:
                    out["hc"] += 1; outbad["hc"] += (not ok)
        if 1 <= c <= m - 1:
            for i in range(0, v):
                ok = dig(b, N2, i) == sqLo(b, c, i)
                if i >= 2:
                    n += 1; bad += (not ok)
                else:
                    out["ls"] += 1; outbad["ls"] += (not ok)
                ok = dig(b, N3, i) == cubeDig(b, c, -i - 1)
                if i >= 3:
                    n += 1; bad += (not ok)
                else:
                    out["lc"] += 1; outbad["lc"] += (not ok)
    for b in range(3, 27):
        for a in range(1, b):
            for c in range(0, b):
                if a == c: continue
                for u in range(1, 10):
                    for v in range(1, 10):
                        test(b, a, c, u, v)
    for _ in range(3000):
        b = random.randint(27, 3000); a = random.randint(1, b - 1); c = random.randint(0, b - 1)
        if a == c: continue
        u = random.randint(1, 40); v = random.randint(1, 40)
        test(b, a, c, u, v)
    for b in (2 ** 24, 2 ** 24 + 3, 16777260):       # the size of the theorem, short runs
        for _ in range(60):
            a = random.choice([1, 2, b - 3, b - 2, random.randint(1, b - 2)])
            c = random.choice([1, 2, b - 3, b - 2, random.randint(1, b - 2)])
            if a == c: continue
            test(b, a, c, random.randint(1, 14), random.randint(1, 14))
    report("C1 bridge: sq_hi (k+4<=u), cu_hi (k+5<=u), sq_lo (2<=i<v), cu_lo (3<=i<v)", n, bad)
    report("C2 two-run value identity and digit list", n, valbad)
    report("C3 b^(L-1) <= n < b^L, len(n^2) in {2L-1,2L}, len(n^3) in {3L-2..3L}", n, lenbad)
    print("   (C control, outside the stated ranges the formulas fail in: " +
          ", ".join(f"{k}: {outbad[k]} of {out[k]}" for k in out) + ")")
    # Nice ==> 5 L >= b, cross and inner distinctness: checked on the definition for small bases
    n = bad = 0
    for b in range(4, 40):
        for N in range(1, min(b ** 4, 60000)):
            w = digits(b, N * N) + digits(b, N ** 3)
            if sorted(w) == list(range(b)):
                n += 1
                L = len(digits(b, N))
                if 5 * L < b: bad += 1
    report("C4 nice n has 5*len(n) >= b (all nice n < min(b^4, 60000), b < 40)", n, bad)

# ----------------------------------------------------------------------------------------------
if "D" in SECT:
    # sqHi_form: 1 <= x < m, 0 < s := x^2 % m, q := x^2 / m  ==>  (sqHi b x k + s) % b = (q + (k+1) s) % m
    # sqLo_form: same hyp.                                   ==>  sqLo b x i = ((i s + (m-1-q)) % m + s + 1) % b
    n = bad = 0
    for b in range(3, 140):
        m = b - 1
        for x in range(1, m):
            s = x * x % m; q = x * x // m
            if s == 0: continue
            for k in range(0, 2 * m + 3):
                n += 2
                if (sqHi(b, x, k) + s) % b != (q + (k + 1) * s) % m: bad += 1
                if sqLo(b, x, k) != ((k * s + (m - 1 - q)) % m + s + 1) % b: bad += 1
                if not (sqHi(b, x, k) < b and sqLo(b, x, k) < b and cubeDig(b, x, k) < b and cubeDig(b, x, -k) < b): bad += 1
    report("D1 sqHi_form, sqLo_form (every b < 140, every x with x^2 % m != 0, k <= 2m+2)", n, bad)
    # control: with s = 0 the forms fail
    n = bad = 0
    for b in range(3, 140):
        m = b - 1
        for x in range(1, m):
            s = x * x % m; q = x * x // m
            if s != 0: continue
            for k in range(0, 6):
                n += 1
                if (sqHi(b, x, k) + s) % b != (q + (k + 1) * s) % m or sqLo(b, x, k) != ((k * s + (m - 1 - q)) % m + s + 1) % b: bad += 1
    print(f"   (D control: with x^2 % m = 0 the forms fail in {bad} of {n} instances)")
    # cube phase: cubeDig b x k = floor(b * fract(cubeNum/m^3)); b*cubeNum/m^3 is not an integer when gcd(x,m)=1... (m prime)
    n = bad = 0
    for b in [4, 6, 8, 12, 14, 18, 20, 24, 30, 32, 38, 42, 44, 48, 54, 60, 62, 68, 72, 74, 80, 84, 90, 98, 102]:
        m = b - 1
        assert is_prime(m)
        for x in range(1, m):
            for k in range(-30, 31):
                n += 1
                Nk = cubeNum(m, x, k)
                fr = Fr(Nk, m ** 3) - (Nk // m ** 3)
                if math.floor(b * fr) != cubeDig(b, x, k): bad += 1
                if (b * Nk) % m ** 3 == 0: bad += 1          # phase_not_int
                if (b * Nk) % m == 0: bad += 1
    report("D2 cubeDig = floor(b*fract(phase)); b*phase not an integer (prime m)", n, bad)

# ----------------------------------------------------------------------------------------------
if "E" in SECT:
    n = bad = 0
    for b in list(range(6, 60)) + [2 ** 24, 2 ** 24 + 3]:
        m = b - 1
        # explicit evaluations used for a = 1 and a = m - 1 (m >= 5)
        n += 4
        if sqHi(b, 1, 1) != 1 or cubeDig(b, 1, 2) != 1: bad += 1
        if sqHi(b, m - 1, 4) != 2 or cubeDig(b, m - 1, 2) != 2: bad += 1
        rng = range(1, 9) if b < 60 else (1, 2, 3, 9)
        for u in rng:
            for v in rng:
                L = u + v
                for a in range(1, b) if b < 60 else (1, 2, m - 1, m):
                    # c in {0, 1}: unit digits of n^2 and n^3 are equal
                    for c in (0, 1):
                        if c == a: continue
                        N = tworun(b, a, c, u, v); n += 1
                        if dig(b, N * N, 0) != dig(b, N ** 3, 0): bad += 1
                    # c = m, v >= 2: cube digits 0 and 1 are both m
                    if a != m and v >= 2:
                        N = tworun(b, a, m, u, v); n += 1
                        if not (dig(b, N ** 3, 0) == m and dig(b, N ** 3, 1) == m): bad += 1
                    # c = m - 1, v >= 2: square digits 0 and 1 are both 4
                    if a != m - 1 and v >= 2:
                        N = tworun(b, a, m - 1, u, v); n += 1
                        if not (dig(b, N * N, 0) == 4 and dig(b, N * N, 1) == 4): bad += 1
                for c in range(0, b - 1) if b < 60 else (0, 1, 2, m - 1):
                    # a = m, u >= 2: the leading digits of n^2 and n^3 are both m, at positions 2L-1 and 3L-1
                    if u >= 2:
                        N = tworun(b, m, c, u, v); n += 1
                        if not (dig(b, N * N, 2 * L - 1) == m and dig(b, N ** 3, 3 * L - 1) == m): bad += 1
                        if not (len(digits(b, N * N)) == 2 * L and len(digits(b, N ** 3)) == 3 * L): bad += 1
    report("E special digits (c in {0,1,m-1,m}; a = m; sqHi/cubeDig at 1 and m-1)", n, bad)

# ----------------------------------------------------------------------------------------------
if "F" in SECT:
    n = bad = 0; worst = 0.0
    for b in (2, 3, 4, 5, 7, 12, 30, 61, 200):
        # coefficients: nonnegative, ct(0) = 1/(2b), ct(b-1) = (b+2)/(4b^2), ct(2b-2) = (1-cos(pi/b))/(2b^2), ct(2b-1) = 0
        for h in range(0, 2 * b):
            n += 1
            if ct(b, h) < -1e-15: bad += 1
        n += 5
        if abs(ct(b, 0) - 1 / (2 * b)) > 1e-15: bad += 1
        if abs(ct(b, b - 1) - (b + 2) / (4 * b * b)) > 1e-15: bad += 1
        if abs(ct(b, 2 * b - 2) - (1 - math.cos(math.pi / b)) / (2 * b * b)) > 1e-15: bad += 1
        if abs(ct(b, 2 * b - 1)) > 1e-15: bad += 1
        if ct(b, 2 * b - 2) > math.pi ** 2 / (4 * b ** 4) + 1e-18: bad += 1
        # Psi(0) = 1
        if abs(Psi(b, 0.0) - 1) > 1e-12: bad += 1
        # the closed identity  4 b^2 Psi(t) (1 - cos 2 pi t)(cos 2 pi t - cos(pi/b)) = (1 - cos 4 pi b t)(1 - cos(pi/b))
        for _ in range(400):
            t = random.random(); n += 1
            x = math.cos(2 * math.pi * t); y = math.cos(math.pi / b)
            lhs = 4 * b * b * Psi(b, t) * (1 - x) * (x - y); rhs = (1 - math.cos(4 * math.pi * b * t)) * (1 - y)
            worst = max(worst, abs(lhs - rhs))
            if abs(lhs - rhs) > 1e-9: bad += 1
            # sign: cos 2 pi t < cos(pi/b)  ==>  Psi(t) <= 0
            if x < y and Psi(b, t) > 1e-13: bad += 1
        # the two telescoping identities, N = 2b, y = pi/b
        for _ in range(100):
            x = random.uniform(-7, 7); N = 2 * b; y = math.pi / b; n += 2
            fe = N * (1 - math.cos(x)) + sum(2 * (N - h) * math.cos(h * x) * (1 - math.cos(x)) for h in range(1, N))
            if abs(fe - (1 - math.cos(N * x))) > 1e-8: bad += 1
            se = sum(2 * math.sin(h * y) * math.cos(h * x) * (math.cos(x) - math.cos(y)) for h in range(1, N))
            if abs(se - (math.sin((N - 1) * y) * math.cos(N * x) - math.sin(N * y) * math.cos((N - 1) * x) + math.sin(y))) > 1e-8: bad += 1
            if abs(se - math.sin(y) * (1 - math.cos(N * x))) > 1e-8: bad += 1
    report("F1 minorant polynomial: coefficients, Psi(0)=1, closed identity, sign", n, bad, f"(max identity error {worst:.2e})")
    # cos_lt_of_digit_ne: y < b, b*phi not an integer, floor(b*fract(phi)) != y  ==>  cos(2 pi (phi - (y+1/2)/b)) < cos(pi/b)
    n = bad = 0
    for _ in range(200000):
        b = random.randint(2, 40); y = random.randint(0, b - 1); phi = random.uniform(-5, 5)
        fr = phi - math.floor(phi)
        if math.floor(b * fr) == y: continue
        if abs(b * phi - round(b * phi)) < 1e-9: continue
        n += 1
        if not math.cos(2 * math.pi * (phi - (y + 0.5) / b)) < math.cos(math.pi / b): bad += 1
    report("F2 cos_lt_of_digit_ne", n, bad)
    # cos_lt_of_not_dvd: d integer, b does not divide d ==> cos(2 pi d / b) < cos(pi/b)
    n = bad = 0
    for b in range(2, 80):
        for d in range(-3 * b, 3 * b + 1):
            if d % b == 0: continue
            n += 1
            if not math.cos(2 * math.pi * d / b) < math.cos(math.pi / b): bad += 1
    report("F3 cos_lt_of_not_dvd", n, bad)
    # the written proof's polynomial (coefficients F(h/b)/b, |h| < 2b) has the same sign property (XII5 Lemma 3 + Poisson)
    n = bad = 0
    def Fw(t):
        t = abs(t); return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0
    for b in (2, 3, 5, 12, 40):
        for _ in range(300):
            t = random.random(); n += 1
            val = sum(Fw(h / b) / b * math.cos(2 * math.pi * h * t) for h in range(-2 * b + 1, 2 * b))
            if math.cos(2 * math.pi * t) < math.cos(math.pi / b) - 1e-12 and val > 1e-12: bad += 1
            # closed form of the blueprint's remark
            ph = math.pi * t; al = math.pi / (2 * b)
            den = 4 * b * math.sin(ph) ** 2 * (math.sin(al) ** 2 - math.sin(ph) ** 2)
            if abs(den) > 1e-6:
                cf = math.sin(2 * b * ph) ** 2 * (math.sin(al) ** 2 / b + math.sin(ph) ** 2 * (math.sin(2 * al) / math.pi - 1 / b)) / den
                if abs(cf - val) > 1e-7: bad += 1
    report("F4 written minorant (XII5 Lemma 3 periodised): sign and closed form", n, bad)

# ----------------------------------------------------------------------------------------------
def phase(m, X, k): return X * (m * m * (k * (k - 1) / 2) + m * k + 1) / m ** 3
def phase_mod1(m, X, k, h=1):
    """h * X * (m^2 C(k,2) + m k + 1) / m^3 modulo 1, exactly reduced before the division"""
    return ((h * X * (m * m * (k * (k - 1) // 2) + m * k + 1)) % m ** 3) / m ** 3

if "G" in SECT:
    # gauss_fejer: m prime, T <= m, m does not divide c ==>
    #   | sum_{k',k''<T} ee( c u(u-1)/(2m) + beta u + gamma ) | <= T sqrt(m),  u = k0 + k' - k''
    n = bad = 0; worst = 0.0
    for m in (3, 5, 7, 11, 13, 23, 37, 53, 101):
        for _ in range(60):
            T = random.randint(1, m); c = random.randint(-3 * m, 3 * m)
            if c % m == 0: continue
            beta = random.uniform(-1, 1); gamma = random.uniform(-1, 1); k0 = random.randint(-50, 50)
            S = 0
            for k1 in range(T):
                for k2 in range(T):
                    u = k0 + k1 - k2
                    S += ee(((c * (u * (u - 1) // 2)) % m) / m + beta * u + gamma)
            n += 1; worst = max(worst, abs(S) / (T * math.sqrt(m)))
            if abs(S) > T * math.sqrt(m) * (1 + 1e-9): bad += 1
    report("G1 gauss_fejer", n, bad, f"(max ratio {worst:.4f})")
    # sum over a full period: sum_{k<m} ee(n k / m) = m if m | n else 0
    n = bad = 0
    for m in range(1, 40):
        for nn in range(-2 * m, 2 * m + 1):
            S = sum(ee(((nn * k) % m) / m) for k in range(m)); n += 1
            if abs(S - (m if nn % m == 0 else 0)) > 1e-9: bad += 1
    report("G2 sum_ee_full_period", n, bad)
    # resonant frequency: for integer X, | sum_{k',k''<T} ee(m * phase(k0+k'-k'')) | = | sum_{k<T} ee(k X/m) |^2
    n = bad = 0
    for m in (5, 7, 11, 13, 31):
        for _ in range(60):
            T = random.randint(1, m); X = random.randint(1, 4 * m); k0 = random.randint(-30, 30)
            S = sum(ee(phase_mod1(m, X, k0 + k1 - k2, m)) for k1 in range(T) for k2 in range(T))
            D = abs(sum(ee(((k * X) % m) / m) for k in range(T))) ** 2
            n += 1
            if abs(abs(S) - D) > 1e-7: bad += 1
    report("G3 Us(m) = |sum ee(kX/m)|^2 in modulus", n, bad)
    # dirichlet kernel: | sum_{k<T} ee(k z) | = |sin(pi T z)| / |sin(pi z)|
    n = bad = 0
    for _ in range(3000):
        T = random.randint(1, 60); z = random.uniform(-3, 3)
        if abs(math.sin(math.pi * z)) < 1e-6: continue
        n += 1
        if abs(abs(sum(ee(k * z) for k in range(T))) - abs(math.sin(math.pi * T * z)) / abs(math.sin(math.pi * z))) > 1e-7: bad += 1
    report("G4 Dirichlet kernel modulus", n, bad)

# ----------------------------------------------------------------------------------------------
def median_split(T, a, b_):
    """the construction of the blueprint: theta = least value with T <= 2 #{j<T : b_j <= theta}"""
    theta = 0
    while not T <= 2 * sum(1 for j in range(T) if b_[j] <= theta): theta += 1
    Jm = [j for j in range(T) if b_[j] <= theta]; Jp = [j for j in range(T) if b_[j] >= theta]
    Ip = [i for i in range(T) if a[i] >= theta]; Im = [i for i in range(T) if a[i] < theta]
    if 2 * len(Ip) >= T: return Ip, Jm, 0
    return Im, Jp, 1

if "H" in SECT:
    n = bad = 0
    for _ in range(20000):
        T = random.randint(1, 30); top = random.choice([1, 2, 5, 50, 1000])
        a = [random.randint(0, top) for _ in range(T)]; b_ = [random.randint(0, top) for _ in range(T)]
        I, J, eps = median_split(T, a, b_); n += 1
        ok = 2 * len(I) >= T and 2 * len(J) >= T
        for i in I:
            for j in J:
                if eps == 0 and not b_[j] <= a[i]: ok = False
                if eps == 1 and not a[i] < b_[j]: ok = False
        bad += (not ok)
    report("H median_split (no distinctness assumed)", n, bad)

# ----------------------------------------------------------------------------------------------
if "I" in SECT:
    # half_sample: for unit complex numbers w_0..w_{T-1} and any subset I:
    #   | sum_{i in I} w_i | <= (99/280) T + (1/2) | sum_i w_i | + (5/28) | sum_i w_i^2 |
    n = bad = 0; worst = 0.0
    for _ in range(4000):
        T = random.randint(1, 40)
        kind = random.random()
        if kind < 0.3: th = [random.random() for _ in range(T)]
        elif kind < 0.6:
            st = random.random(); th = [i * st for i in range(T)]
        else:
            cl = [random.random() for _ in range(random.randint(1, 4))]; th = [random.choice(cl) for _ in range(T)]
        w = [ee(t) for t in th]
        S1 = abs(sum(w)); S2 = abs(sum(z * z for z in w))
        bound = 99 / 280 * T + S1 / 2 + 5 / 28 * S2
        best = 0.0
        for d in range(48):                       # best subset for 48 directions
            u = ee(d / 48)
            best = max(best, abs(sum(z for z in w if (z * u.conjugate()).real > 0)))
        for _ in range(5):
            I = [i for i in range(T) if random.random() < 0.5]
            best = max(best, abs(sum(w[i] for i in I)))
        n += 1; worst = max(worst, best / bound if bound > 0 else 0)
        if best > bound + 1e-9: bad += 1
    report("I1 half_sample (beta = 7/10)", n, bad, f"(max ratio {worst:.4f})")
    # pointwise: for |w| = 1, Re w <= 99/280 + Re(w)/2 + (5/28) Re(w^2), and the right side is >= 0
    n = bad = 0
    for i in range(20001):
        w = ee(i / 20001); n += 1; r = 99 / 280 + w.real / 2 + 5 / 28 * (w * w).real
        if w.real > r + 1e-12 or r < -1e-12: bad += 1
    report("I2 pointwise majorant", n, bad)
    # ap_sum (Lemma S): a_i = (l + (T+i) s) % m, h in {1,2}:
    #   | sum_{i<T} ee(h a_i / b) | <= | sum_{i<T} ee(h (l + (T+i) s) / m) | + 2 pi h T / b,  and the first is <= m / (2 |sigma_h|)
    n = bad = 0
    for _ in range(4000):
        m = random.choice([7, 11, 13, 101, 257, 1009, 65537]); b = m + 1
        s = random.randint(1, m - 1); l = random.randint(0, 3 * m); T = random.randint(1, min(m, 300))
        for h in (1, 2):
            S = sum(ee(h * ((l + (T + i) * s) % m) / b) for i in range(T))
            G = sum(ee(((h * (l + (T + i) * s)) % m) / m) for i in range(T))
            sig = (h * s) % m
            sig = min(sig, m - sig)
            n += 1
            if abs(S) > abs(G) + 2 * math.pi * h * T / b + 1e-9: bad += 1
            if sig > 0 and abs(G) > m / (2 * sig) + 1e-9: bad += 1
    report("I3 ap_sum and the geometric bound", n, bad)

# ----------------------------------------------------------------------------------------------
if "J" in SECT:
    # real ends at small prime m: the largest T for which the two windows have no common digit, both ends;
    # then every step of the certificate with that T.
    def ends(b, x, low, Tcap):
        m = b - 1; s = x * x % m; q = x * x // m
        if not low:
            Y = lambda p: sqHi(b, x, p); A = -s; l0 = q + s; k0f = lambda T: T + 1
        else:
            Y = lambda p: sqLo(b, x, p + 1); A = s + 1; l0 = s + m - 1 - q; k0f = lambda T: -T - 3
        best = 0
        for T in range(1, Tcap + 1):
            k0 = k0f(T)
            sq = {Y(p) for p in range(1, 2 * T)}
            cu = {cubeDig(b, x, k0 + kap) for kap in range(-T + 1, T)}
            if sq & cu: break
            best = T
        return best, Y, A, l0, k0f
    n = bad = 0; nends = 0; stats = []
    worst_g = 0.0; worst_mass = 0.0; maxsum = -1e9
    for b in (60, 62, 68, 72, 74, 80, 84, 90, 98, 102, 104, 108, 110, 114, 128, 132, 138, 140, 150, 152, 158, 164, 168, 174, 180, 182, 192, 194, 198, 200,
              212, 224, 228, 230, 234, 240, 242, 252, 258, 264, 270, 272, 278, 282, 284, 294, 308, 312, 314, 318, 332, 338, 348, 350, 354, 360, 368, 374, 380, 384,
              390, 398, 402, 410, 420, 422, 432, 434, 440, 444, 450, 458, 462, 464, 468, 480, 488, 492, 500, 504, 510, 522, 524, 542, 548, 558, 564, 570, 572, 578,
              588, 594, 600, 602, 608, 614, 618, 620, 632, 642, 644, 648, 654, 660, 662, 674, 678, 684, 692, 702, 710, 720, 728, 734, 740, 744, 752, 758, 762, 770,
              774, 788, 798, 810, 812, 822, 824, 828, 830, 840, 854, 858, 860, 864, 878, 882, 884, 888, 908, 912, 920, 930, 938, 942, 948, 954, 968, 972, 978, 984, 992, 998):
        m = b - 1
        if not is_prime(m): continue
        cands = []
        for x in range(2, m - 1):
            for low in (False, True):
                T, Y, A, l0, k0f = ends(b, x, low, m)
                if T >= max(4, m // 45): cands.append((T, x, low))
        cands.sort(reverse=True)
        for (T, x, low) in cands[:2]:
            Tm, Y, A, l0, k0f = ends(b, x, low, m)
            assert Tm == T
            T = min(T, 26)                     # nested windows: any smaller T is collision-free as well
            k0 = k0f(T); s = x * x % m; X = x ** 3
            nends += 1; stats.append((b, x, "low" if low else "high", Tm))
            a = [(l0 + (T + i) * s) % m for i in range(T)]; bb = [(j * s) % m for j in range(T)]
            I, J, eps = median_split(T, a, bb); nI, nJ = len(I), len(J)
            # digits on the rectangle: Y(T+i-j) = A + eps*m + a_i - b_j (mod b); a injective on [0,T)
            n += 1
            if any((Y(T + i - j) - (A + eps * m + a[i] - bb[j])) % b != 0 for i in I for j in J): bad += 1
            if len(set(a)) != T or len(set(bb)) != T: bad += 1
            ph = [phase_mod1(m, X, k0 + kap) for kap in range(-T + 1, T)]
            wk = [T - abs(kap) for kap in range(-T + 1, T)]          # number of (k',k'') with k'-k'' = kap
            # (i) direct sum of Psi over the quadruples is <= 0 (closed form of Psi; no boundary point occurs)
            direct = 0.0
            for i in I:
                for j in J:
                    y = Y(T + i - j)
                    for idx, f in enumerate(ph):
                        direct += wk[idx] * Psi_closed(b, f - (y + 0.5) / b)
            maxsum = max(maxsum, direct)
            n += 1
            if direct > 1e-9: bad += 1
            # (ii) the expansion in frequencies equals the direct sum
            tot = ct(b, 0) * nI * nJ * T * T
            massP = massQ = 0.0; gmax = 0.0
            Um = None; Pm = None; Qm = None
            for h in range(1, 2 * m + 1):
                Us = sum(wk[idx] * ee(((h * X * (m * m * ((k0 + kap) * (k0 + kap - 1) // 2) + m * (k0 + kap) + 1)) % m ** 3) / m ** 3)
                         for idx, kap in enumerate(range(-T + 1, T)))
                Ps = sum(ee(-h * a[i] / b) for i in I); Qs = sum(ee(-h * bb[j] / b) for j in J)
                Vs = sum(ee(-h * Y(T + i - j) / b) for i in I for j in J)
                if abs(abs(Vs) - abs(Ps) * abs(Qs)) > 1e-7: bad += 1          # Vs_norm
                tot += 2 * ct(b, h) * (ee(-h / (2 * b)) * Vs * Us).real
                massP += ct(b, h) * abs(Ps) ** 2; massQ += ct(b, h) * abs(Qs) ** 2
                if h % m != 0:
                    gmax = max(gmax, abs(Us) / (T * math.sqrt(m)))
                if h == m: Um, Pm, Qm = Us, Ps, Qs
            n += 4
            if abs(tot - direct) > 1e-6 * max(1.0, abs(direct)): bad += 1
            worst_g = max(worst_g, gmax)
            if gmax > 1 + 1e-9: bad += 1                                         # gauss
            worst_mass = max(worst_mass, massP / (nI / 2), massQ / (nJ / 2))
            if massP > nI / 2 + 1e-9 or massQ > nJ / 2 + 1e-9: bad += 1          # mass
            # resonant: |Us(m)| = |sum ee(kX/m)|^2 ; Ps(m) = sum ee(a_i/b) in modulus
            D = abs(sum(ee(((k * X) % m) / m) for k in range(T))) ** 2
            if abs(abs(Um) - D) > 1e-6: bad += 1
            if abs(abs(Pm) - abs(sum(ee(a[i] / b) for i in I))) > 1e-7: bad += 1
            # (iii) the certificate inequality of the blueprint (cert)
            lhs = nI * nJ * T * T / (2 * b)
            rhs = T * math.sqrt(m) * (nI + nJ) / 2 + 2 * (b + 2) / (4 * b * b) * abs(Pm) * abs(Qm) * D + 2 * ct(b, 2 * m) * nI * nJ * T * T
            n += 1
            if lhs > rhs + 1e-9: bad += 1
    report("J certificate steps on real collision-free windows (prime m < 1000)", n, bad,
           f"({nends} ends; max Gauss ratio {worst_g:.4f}; max mass ratio {worst_mass:.4f}; max direct sum {maxsum:.3e})")
    stats.sort(key=lambda t: -t[3] / t[0])
    print("   longest windows found (b, x, end, T): " + ", ".join(str(t) for t in stats[:8]))

# ----------------------------------------------------------------------------------------------
if "K" in SECT:
    # The numerical lemmas of Endgame, with rational arithmetic and the bounds 3.1415 < pi < 3.1416 only.
    PI_LO, PI_HI = Fr(31415, 10000), Fr(31416, 10000)
    n = bad = 0
    def chk(name, cond, margin):
        global n, bad
        n += 1
        if not cond: bad += 1
        print(f"   {name}: {'ok' if cond else 'FAIL'} (margin {float(margin):.6f})")
    for b in (2 ** 24, 2 ** 24 + 1, 2 ** 24 + 19, 2 ** 25, 10 ** 8, 10 ** 12, 10 ** 30):
        m = b - 1; T = Tof(b)
        print(f"  b = {b}: T = {T}")
        chk("K1 20T+50 <= b <= 20T+69, T <= m, 1 <= T", 20 * T + 50 <= b <= 20 * T + 69 and 1 <= T <= m, Fr(1))
        # K3: 4 b sqrt(m) <= 0.391 T^2   <==  (4 b)^2 m <= 0.391^2 T^4
        chk("K3 4 b sqrt(m) <= (391/1000) T^2", (4 * b) ** 2 * m <= Fr(391, 1000) ** 2 * T ** 4, Fr(391, 1000) - Fr(4 * b) * Fr(math.isqrt(m) + 1) / T ** 2)
        # K4: kappa0 := (1 - 391/1000 - pi^2/b^3)/(1 + 2/b) >= 608/1000
        k0 = (1 - Fr(391, 1000) - PI_HI ** 2 / Fr(b) ** 3) / (1 + Fr(2, b))
        chk("K4 (1 - 0.391 - pi^2/b^3)/(1+2/b) >= 0.608", k0 >= Fr(608, 1000), k0 - Fr(608, 1000))
        # K5: T sin(9 pi/m) >= 1.41 using sin x >= x - x^3/6 and pi >= 3.1415; then 1/1.41^2 <= 0.51
        x9 = 9 * PI_LO / m; x9h = 9 * PI_HI / m
        lower = T * (x9 - x9h ** 3 / 6)
        chk("K5 T sin(9pi/m) >= 1.41 and 1/1.41^2 <= 0.51", lower >= Fr(141, 100) and 1 / Fr(141, 100) ** 2 <= Fr(51, 100), lower - Fr(141, 100))
        # K6: 8T/m <= 2/5 ; cos(pi/10) <= 1 - x^2/2 + 5 x^4/96 at x = pi/10 (decreasing in x on [0,1]: use PI_LO for x^2, PI_HI for x^4)
        cosub = 1 - (PI_LO / 10) ** 2 / 2 + 5 * (PI_HI / 10) ** 4 / 96
        x8 = 8 * PI_LO / m; x8h = 8 * PI_HI / m
        low8 = T * (x8 - x8h ** 3 / 6)
        chk("K6 8T/m <= 2/5, cos(pi/10) <= 0.9512, T sin(8pi/m) >= 1.2565, (0.9512/1.2565)^2 <= 0.6",
            Fr(8 * T, m) <= Fr(2, 5) and cosub <= Fr(9512, 10000) and low8 >= Fr(12565, 10000) and (Fr(9512, 10000) / Fr(12565, 10000)) ** 2 <= Fr(6, 10),
            Fr(6, 10) - (Fr(9512, 10000) / Fr(12565, 10000)) ** 2)
        # K7: 99/140 + (19/14) (m / (502 T)) + (4 pi / b)(6/7) <= 0.762 ; 0.762^2 < 0.608
        val = Fr(99, 140) + Fr(19, 14) * Fr(m, 502 * T) + 4 * PI_HI / b * Fr(6, 7)
        chk("K7 99/140 + (19/14) m/(502 T) + (24/7) pi/b <= 0.762 and 0.762^2 < 0.608", val <= Fr(762, 1000) and Fr(762, 1000) ** 2 < Fr(608, 1000), Fr(762, 1000) - val)
        chk("K8 250^3 + 8*49 < m", 250 ** 3 + 8 * 49 < m, Fr(m - 250 ** 3 - 392))
    # K3 for every b >= 2^24 through the chain used in Lean: r = sqrt(m) >= 4095, 20 T >= r^2 - 68:
    #   1600 (r^2+1) r <= 0.391 (r^2 - 68)^2  for r >= 4095  (polynomial; checked on a grid and by the factorisation below)
    g = lambda r: Fr(391, 1000) * (r * r - 68) ** 2 - 1600 * (r * r + 1) * r
    ok = all(g(Fr(r)) > 0 for r in list(range(4095, 6000)) + [10 ** k for k in range(4, 30)])
    # lower bound valid for r >= 4095: g(r) >= r^2 (0.391 r^2 - 1600 r - 54) - 1600 r >= r^2 (r (0.391 r - 1600) - 54) - 1600 r
    ok2 = Fr(391, 1000) * 4095 - 1600 > 1 and 4095 * 1 - 54 > 1 and 4095 ** 2 > 1600 * 4095
    chk("K3' monotone chain for all b >= 2^24 (r = sqrt m >= 4095)", ok and ok2, g(Fr(4095)) / Fr(4095) ** 4)
    # float picture of the true quantities at b = 2^24 (for the record; not used by the proof)
    b = 2 ** 24; m = b - 1; T = Tof(b)
    kap = (1 - 4 * b * math.sqrt(m) / T ** 2 - math.pi ** 2 / b ** 3) / (1 + 2 / b)
    D8 = (math.sin(8 * math.pi * T / m) / (T * math.sin(8 * math.pi / m))) ** 2
    D9 = (1 / (T * math.sin(9 * math.pi / m))) ** 2
    P = 99 / 140 + (19 / 14) * m / (502 * T) + 24 / 7 * math.pi / b
    print(f"   true values at b = 2^24: kappa0 = {kap:.5f}, D_T(8/m) = {D8:.5f}, bound for |tau|>=9: {D9:.5f}, P bound = {P:.5f}, P^2 = {P*P:.5f}")
    report("K numerical lemmas at the extreme parameters", n, bad)

# ----------------------------------------------------------------------------------------------
if "L" in SECT:
    # endgame arithmetic: |tau| <= 7, tau != 0, |sigma| <= 250, h in {1,2}, sigma^3 = h^3 tau^2 ==> sigma = h (and tau^2 = 1)
    n = bad = 0
    for h in (1, 2):
        for tau in range(-7, 8):
            if tau == 0: continue
            for sig in range(-250, 251):
                if sig ** 3 == h ** 3 * tau * tau:
                    n += 1
                    if sig != h: bad += 1
    report("L1 sigma^3 = h^3 tau^2 forces sigma = h", n, bad)
    # x^2 = 1 (mod m), m prime, 2 <= x <= m-2 impossible; s^3 = X^2 (mod m) for s = x^2 % m, X = x^3
    n = bad = 0
    for m in (5, 7, 11, 13, 17, 19, 23, 101, 997):
        for x in range(2, m - 1):
            n += 1
            if (x * x) % m == 1: bad += 1
            if ((x * x % m) ** 3 - (x ** 3) ** 2) % m != 0: bad += 1
    report("L2 x^2 != 1 (mod m) for 2 <= x <= m-2; s^3 = X^2 (mod m)", n, bad)
    # small_dist: if no integer r with |r| <= R has m | z - r, then | z/m - round(z/m) | >= (R+1)/m
    n = bad = 0
    for _ in range(20000):
        m = random.randint(2, 500); z = random.randint(-5000, 5000); R = random.randint(0, m)
        if any((z - r) % m == 0 for r in range(-R, R + 1)): continue
        n += 1
        d = abs(Fr(z, m) - round(Fr(z, m)))
        if d < Fr(R + 1, m): bad += 1
    report("L3 small_dist", n, bad)

# ----------------------------------------------------------------------------------------------
if "M" in SECT:
    # full scale: the first b >= 2^24 with b - 1 prime; T = (b-50)/20; for selected digits x the core theorem's
    # conclusion (a common digit in the two windows), both ends.  Windows: squares p in [1, 2T-1]; cubes
    # k in [2, 2T] (high), k in [-2T-2, -4] (low).
    b = 2 ** 24
    while not is_prime(b - 1): b += 1
    m = b - 1; T = Tof(b)
    print(f"  first b >= 2^24 with b-1 prime: b = {b}, T = {T}")
    xs = [2, 3, 4, 5, m - 2, m - 3, m - 4, 4096, 65536, m // 2, m // 3] + [random.randint(2, m - 2) for _ in range(6)]
    if m % 3 == 2:
        e = (2 * m - 1) // 3
        for tau in (2, 8, -8, 27, -27, 5, -3, 12):
            xs.append(pow(tau % m, e, m))
    n = bad = 0; maxpos = 0
    for x in xs:
        if not 2 <= x <= m - 2: continue
        s = x * x % m; q = x * x // m
        for low in (False, True):
            # square digits by the AP form (tested in D): position of each value
            sqpos = {}
            if not low:
                for p in range(1, 2 * T):
                    y = ((q + (p + 1) * s) % m - s) % b
                    if y not in sqpos: sqpos[y] = p
                ks = range(2, 2 * T + 1)
            else:
                for p in range(1, 2 * T):
                    y = (((p + 1) * s + (m - 1 - q)) % m + s + 1) % b
                    if y not in sqpos: sqpos[y] = p
                ks = range(-4, -2 * T - 3, -1)
            found = None; X = x ** 3; m3 = m ** 3
            for cnt, k in enumerate(ks):
                d = b * ((X * (m * m * (k * (k - 1) // 2) + m * k + 1)) % m3) // m3
                if d in sqpos:
                    found = (k, sqpos[d], d); break
            n += 1
            if found is None: bad += 1
            else:
                maxpos = max(maxpos, abs(found[0]), found[1])
                # confirm with the definitions
                k, p, d = found
                yy = sqHi(b, x, p) if not low else sqLo(b, x, p + 1)
                if yy != d or cubeDig(b, x, k) != d: bad += 1
    report("M core theorem's conclusion at full scale, selected digits, both ends", n, bad, f"(largest index used {maxpos})")

print(f"TOTAL FAILURES {FAIL}")
