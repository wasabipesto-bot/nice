# N6 referee: independent exact checks (Python integers and Fraction only).
# Written by the referee; no text of the outside package is used.
import sys
from fractions import Fraction
from math import gcd

out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

def odd_part(b):
    while b % 2 == 0:
        b //= 2
    return b

def v(p, n):
    n = abs(n); e = 0
    while n % p == 0:
        n //= p; e += 1
    return e

ELLS = [5, 7, 13, 101, 1009]   # b = 10, 14, 26, 202, 2018

# ---- N6.2 sanity: smallness of k0, k1 by the definition of `high`, and the inequality chain
def is_small(k, A, H):
    # small iff NOT high, high: every q != 0, |q| <= H has H < |q k - z A| for all z
    for q in range(1, H + 1):
        r = (q * k) % A
        if min(r, A - r) <= H:
            return True
    return False

for (b, a, m, H) in [(34, 4, 1, 32), (34, 4, 2, 34), (38, 5, 1, 64), (62, 6, 3, 128)]:
    vv = v(2, b); A = b ** (2 * a + m)
    ok_h = 2 ** (a * vv + 1) <= H and H ** 4 <= b ** a and H >= 3
    k1 = A // 2 ** (a * vv + 1)
    frac = Fraction(k1, b ** (a + m)) % 1
    delta = Fraction(H, b ** (a + m))
    chain = (delta < Fraction(1, 4), 2 * delta * b <= Fraction(2 * H, b ** a),
             Fraction(2 * H, b ** a) <= Fraction(2, H ** 3), Fraction(2, H ** 3) < Fraction(1, H ** 2))
    say("N62", b, a, m, H, "hyp", ok_h, "k0 small", is_small(0, A, H), "k1 small", is_small(k1, A, H),
        "k1/b^(a+m) mod 1 =", frac, "chain", all(chain))

# ---- N6.2 at position s = l (the position the package's sample_l1 uses), Gram value lower bound
# x = (1/2 + eps) b^s with |eps| <= 2 delta: N*||x|| < 1/2 implies |sum_{k<N} e(kx)| >= 2N/pi
import math
# package-shaped relations: H >= 2^(a+1), H^40 <= b^l <= b^a, m >= 2l (b = 2*3^27, not a prime times 2;
# N6.2 needs only b even and not a power of 2)
bP = 2 * 3 ** 27; aP = 12; lP = 12; mP = 24; HP = 2 ** 13
AP = bP ** (2 * aP + mP); k1P = AP // 2 ** (aP + 1)
say("N62-pkg", "H^40<=b^l", HP ** 40 <= bP ** lP, "l<=a", lP <= aP, "2l<=m", 2 * lP <= mP, "2^(a+1)<=H", 2 ** (aP + 1) <= HP,
    "k0 small", is_small(0, AP, HP), "k1 small", is_small(k1P, AP, HP), "k1/b^(a+m) mod 1", Fraction(k1P, bP ** (aP + mP)) % 1)
for (b, a, m, H, l) in [(34, 4, 3, 32, 1), (38, 5, 4, 64, 2), (bP, aP, mP, HP, lP)]:
    delta = Fraction(H, b ** (a + m)); N = b ** (m - l)
    say("N62-s=l", b, a, m, H, l, "N*2delta*b^l =", float(N * 2 * delta * b ** l), "< 1/2:",
        N * 2 * delta * b ** l < Fraction(1, 2), "2N/pi > H^2:", 2 * N / math.pi > H ** 2)

# ---- N6.1 both directions by exhaustion at small parameters
def clears(b, a, H):
    # for every 0<q<=H and r (r mod q suffices): reduced denominator of r b^a / q coprime to b
    ba = b ** a
    for q in range(1, H + 1):
        for r in range(q):
            den = q // gcd(r * ba, q)
            if gcd(den, b) != 1:
                return False
    return True

def crit(b, a, H):
    ps = [p for p in range(2, b + 1) if b % p == 0 and all(p % d for d in range(2, p))]
    for p in ps:
        e = 0
        while p ** (e + 1) <= H:
            e += 1
        if e > a * v(p, b):
            return False
    return True

bad = 0; tot = 0
for b in range(2, 31):
    for a in range(1, 4):
        for H in range(1, min(b ** a, 60) + 1):
            tot += 1
            if clears(b, a, H) != crit(b, a, H):
                bad += 1
say("N61 exhaustive b<=30, a<=3, H<=min(b^a,60): cases", tot, "disagreements", bad)

# ---- N6.0: digit-sum class and admissibility
bad = 0
for b in range(3, 400):
    m1 = b - 1
    target = (b * (b - 1) // 2) % m1
    has = any((n * n + n ** 3) % m1 == target for n in range(m1))
    if (b % 4 != 3) != has:
        bad += 1
    if b % 2 == 0 and (0 + 0) % m1 != target:
        bad += 1
    if b % 4 == 1:
        r = (b - 3) // 2
        if (r * r + r ** 3) % m1 != target:
            bad += 1
say("N60 digit-sum class: b in [3,400), mismatches", bad)

# ---- N6.3 exhaustive: b f_k <= b^k (4k^2-2k+4+(4k+1)m) <= 2 b^k startCost
def digits_low(x, b, k):
    return [(x // b ** i) % b for i in range(k)]

for ell in [5, 7, 11, 13]:
    b = 2 * ell
    for k in [1, 2, 3]:
        if b ** k > 20000:
            continue
        for F in [set(), {0}, {1, 2, 3}, set(range(0, b, 3))]:
            mF = len(F); f = 0
            for n in range(b ** k):
                x0 = n % b
                irr = x0 % ell == 0 or (x0 - 1) % ell == 0 or (3 * x0 - 2) % ell == 0
                w = digits_low(n * n, b, k) + digits_low(n ** 3, b, k)
                good = len(set(w)) == len(w) and not (set(w) & F)
                if irr or not good:
                    f += 1
            C = 4 * k * k - 2 * k + 4 + (4 * k + 1) * mF
            sc = 2 * k * k + k + (2 * k + 3) * mF
            say("N63", b, k, "m", mF, "b*f", b * f, "<= b^k*C", b ** k * C, b * f <= b ** k * C,
                "C<=2sc", C <= 2 * sc)

# ---- N6.5
ok = all((193 * u) ** 2 <= 16 ** u for u in range(12, 400))
say("N65 (193u)^2 <= 16^u for 12<=u<400:", ok, " u=11:", (193 * 11) ** 2 <= 16 ** 11)

# ---- Counterexamples C1, C3 (as written and repaired), C4-C8, C9, C10
for ell in ELLS:
    b = 2 * ell
    # C1: a=3, q=2^(a+1) <= H=b^a, r=1
    a = 3; q = 2 ** (a + 1); f = Fraction(b ** a, q) % 1
    c1 = q <= b ** a and gcd(f.denominator, b) != 1
    # C4
    c4 = (4 * ell ** 2) % (b * b) == 0 and 4 % b != 0 and (ell ** 2) % b != 0
    # C5 dyadic_three with q=b, B=b^3
    c5 = (8 * ell ** 3) % b ** 3 == 0 and 8 % b and (ell ** 3) % b and 1 % b
    # C6 drop_shift M=b^2,R=b,u=32,a=l^2
    c6 = 32 % b != 0 and (ell ** 2 * 32) % (b * b) == 0 and (ell ** 2 * b) % (b * b) != 0
    # C7 no_smallAC W=b^2,T=b,A=b,a=l^2,m=4
    c7 = (b * b) % (b * b) == 0 and (ell ** 2) % b != 0 and 0 < 4 < b and (4 * ell ** 2) % (b * b) == 0
    # C8 Retained.no_small R=b, m=2^15, d=l^15, G=b^15, q=j=1 ; Retained fields with P=1, Q=R^38
    R = b; P_, Q_ = 1, b ** 38
    fields = R >= 4 and P_ > 0 and Q_ > 0 and Q_ % (P_ ** 2 * R ** 38) == 0 and Q_ <= P_ ** 2 * R ** 42 \
        and (2 ** 15) % R != 0 and (ell ** 15) % R != 0
    c8 = fields and (1 * 3 * 1 * 2 ** 15 * ell ** 15) % b ** 15 == 0
    say("C1", b, c1, "C4", bool(c4), "C5", bool(c5), "C6", c6, "C7", c7, "C8", c8)

def count_roots(B, u, w):
    return sum(1 for x in range(B) if (2 * u * x + 3 * w * x * x) % B == 0)

for ell in [5, 7, 13]:
    b = 2 * ell
    # C3 as written: K=b^2, X=b, B=b^3, u=v=l^3  (package form needs 2a+1<=k: here a=1,k=2 FAILS)
    B = b ** 3; K = b ** 2; X = b; u = ell ** 3
    hyp = not (((u * K) % B == 0) and ((u * K) % B == 0))
    N = count_roots(B, u, u)
    say("C3 written", b, "hyp", hyp, "N", N, "X*N", X * N, "2B", 2 * B, "2a+1<=k (a=1,k=2):", 3 <= 2)
for ell in [5, 7]:
    b = 2 * ell
    # C3 repaired to the package's form: X=b^a, K=b^k, B=b^e with a=1,k=3,e=4; u=v=l^4
    a, k, e = 1, 3, 4
    B = b ** e; K = b ** k; X = b ** a; u = ell ** 4
    hyp = 2 * a + 1 <= k and not ((u * K) % B == 0 and (u * K) % B == 0)
    N = count_roots(B, u, u)
    say("C3 repaired", b, "a,k,e", a, k, e, "hyp", hyp, "N", N, "X*N", X * N, "2B", 2 * B, "violates:", X * N > 2 * B)

# C9: separateAG at R=b, Q=R^730, r=2^10, j=1, C=l^730, d with 2^720 | 1 + l^10 d
for ell in [1031, 8191, 524287]:
    b = 2 * ell; R = b
    M2 = 2 ** 720
    d = (-pow(ell ** 10, -1, M2)) % M2
    if d == 0:
        d = M2
    r, j, C = 2 ** 10, 1, ell ** 730
    Q = R ** 730
    X = r + j * R ** 10 * d
    hyp = abs(r) <= R and abs(j) <= R and 0 < C < R ** 700 and X != 0 and r != 0 and R >= 36
    say("C9", ell, "hyp", hyp, "Q | C*X:", (C * X) % Q == 0)

# C10: g=1, u=0 (U=1), N=730+42 (M=b^N=R^42 W, W=b^(N-42)), c=10, V=2^(c-1) l^(2N), start*width=b^(2N)/V
for ell in [19, 37]:
    b = 2 * ell; R = b; U = 1; Nn = 772; c = 10
    W = b ** (Nn - 42); Mm = R ** 42 * W; Q = Mm // U
    sw_num = b ** (2 * Nn); Vv = 2 ** (c - 1) * ell ** (2 * Nn)
    sw = sw_num // Vv
    base_ok = Q % R ** 730 == 0 and U * Q == R ** 42 * W and R >= 36 and U > 0 and W > 0
    fits = sw > 0 and (Mm * Mm) % sw == 0 and sw * Vv == Mm * Mm
    ratio = Vv <= U * R ** 10 or Vv % (U * R ** 10) == 0
    say("C10", b, "fits", fits, "BaseAG without dy", base_ok, "ratioAG holds:", ratio)

print("\n".join(out))
