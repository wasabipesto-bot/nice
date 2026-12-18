# PR 78 referee A: exact-digit controls (own program, standard library only).
# Z(k) = floor(b*{F(k)/m}), F(k) = X*C(k,2) + X*k/m + X/m^2 (XII16 §1), computed as
# Z = ((m+1) * (phase mod 2m^3)) // 2m^3, phase = X*(m^2 k(k-1) + 2mk + 2) = 2m^2 F(k).
# Validated against Fraction arithmetic at small m, positive and negative k.
# Class digits: x = 3y, Q*27y^3 = 9mA + e*T  <=>  Q*y^3 == e*T/27 (mod m/3), gcd(y, m/9) = 1.
import sys, random
from fractions import Fraction
from math import gcd, ceil

def Zf(m, X, k):  # reference, exact rationals
    F = X * Fraction(k * (k - 1), 2) + Fraction(X * k, m) + Fraction(X, m * m)
    phi = F / m - (F / m).__floor__()
    return (( m + 1) * phi).__floor__()

def Zi(m, X, k):
    S = 2 * m ** 3
    ph = X * (m * m * k * (k - 1) + 2 * m * k + 2)
    return ((m + 1) * (ph % S)) // S

def factor(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def roots_pp(Q, c, p, k):
    """all y mod p^k with Q y^3 == c, p^k small (brute) or p prime = 2 mod 3, k = 1 (formula)."""
    pk = p ** k
    key = (Q, c, p, k)
    if key in _cache:
        return _cache[key]
    if pk <= 3_000_000:
        r = [y for y in range(pk) if (Q * y * y * y - c) % pk == 0]
    else:
        assert p > 3
        if p <= 3_000_000:
            r1 = [y for y in range(p) if (Q * y * y * y - c) % p == 0]
        else:
            assert p % 3 == 2, p
            t = c * pow(Q, -1, p) % p
            r1 = [pow(t, (2 * p - 1) // 3, p)]
        r = []
        for y in r1:  # Hensel: derivative 3Qy^2 is a unit mod p (p > 3, p does not divide y since c is a unit)
            q = p
            for _ in range(k - 1):
                q2 = q * p
                fy = Q * y ** 3 - c
                y = (y - fy * pow(3 * Q * y * y, -1, q2)) % q2
                q = q2
            assert (Q * y ** 3 - c) % pk == 0
            r.append(y)
    _cache[key] = r
    return r
_cache = {}

def crt(rs, ms):
    r, M = 0, 1
    for ri, mi in zip(rs, ms):
        t = ((ri - r) * pow(M, -1, mi)) % mi
        r += M * t
        M *= mi
    return r % M

def class_digits(m, Q, T, e, want, rng):
    M = m // 3
    c = e * (T // 27)
    f = factor(M)
    ps = list(f.items())
    lists = []
    for p, k in ps:
        rl = roots_pp(Q, c, p, k)
        if not rl:
            return []
        lists.append(rl)
    out = set()
    for _ in range(want * 20):
        y = crt([rng.choice(l) for l in lists], [p ** k for p, k in ps])
        if y == 0 or gcd(y, m // 9) != 1:
            continue
        x = 3 * y
        X = x ** 3
        assert (Q * X - e * T) % (9 * m) == 0 and gcd(x * x, m) == 9 and 1 <= x < m
        out.add(x)
        if len(out) >= want:
            break
    return sorted(out)

def first_collision(m, X, a, W):
    """first j >= a whose label already occurred in [a, j); exact bitset over labels 0..m."""
    seen = bytearray(m // 8 + 1)
    S = 2 * m ** 3
    b = m + 1
    k = a
    ph = (X * (m * m * k * (k - 1) + 2 * m * k + 2)) % S
    d1 = (X * (m * m * (2 * k) + 2 * m)) % S
    d2 = (2 * X * m * m) % S
    for k in range(a, a + W):
        z = (b * ph) // S
        assert k > a + 50 or z == Zi(m, X, k)
        bi, bt = z >> 3, 1 << (z & 7)
        if seen[bi] & bt:
            return None, k
        seen[bi] |= bt
        ph = (ph + d1) % S
        d1 = (d1 + d2) % S
    return None

def all_starts(m, X, lo, hi, W):
    """every start a in [lo, hi): is there a collision i<j in [a, a+W)? streaming prefix max of
    previous-occurrence positions. Labels in [0, m]; last[] holds position+offset."""
    from array import array
    last = array('q', [-(1 << 62)]) * (m + 1)
    S = 2 * m ** 3
    b = m + 1
    # quadratic phase recursion: ph(k) = X*(m^2 k^2 + (2m - m^2) k + 2)
    A2 = X * m * m
    k = lo
    ph = (X * (m * m * k * (k - 1) + 2 * m * k + 2)) % S
    d1 = (X * (m * m * (2 * k) + 2 * m)) % S       # ph(k+1) - ph(k)
    d2 = (2 * A2) % S
    pmax = -(1 << 62)
    worst = 0  # largest needed (j - a + 1) for the first window end
    bad = 0
    for k in range(lo, hi + W - 1):
        z = (b * ph) // S
        p = last[z]
        last[z] = k
        if p > pmax:
            pmax = p
        a = k - W + 1
        if a >= lo and pmax < a:
            bad += 1
        ph = (ph + d1) % S
        d1 = (d1 + d2) % S
    return bad

def main():
    rng = random.Random(78)
    # validation of the label formula
    for m in (36, 72, 99, 126, 207, 1000):
        for X in (1, 8, 27, 125, 999):
            for k in range(-40, 40):
                assert Zf(m, X, k) == Zi(m, X, k), (m, X, k)
    print("label formula validated (Fraction vs integer), k in [-40,40)")
    classes = [(1, 27), (1, 54), (2, 27), (2, 54), (3, 27)]
    mode = sys.argv[1]
    if mode == "sample":
        cases = [
            # (label, m)
            ("H=7,D=2^18", 9 * 2**18 * 7),
            ("H=11,D=2^18", 9 * 2**18 * 11),
            ("H=17,D=2^17", 9 * 2**17 * 17),
            ("H=13,D=3^11", 9 * 3**11 * 13),
            ("H=49,D=2^12*3^2", 9 * 2**12 * 9 * 49),
            ("H=59,D=2^15", 9 * 2**15 * 59),
            ("H=61,D=2^15", 9 * 2**15 * 61),
            ("H=1331,D=2^11", 9 * 2**11 * 1331),
            ("H=1333,D=2^9*3", 9 * 2**9 * 3 * 1333),
            ("H=7*11*13,D=6^5", 9 * 6**5 * 1001),
            ("2P (P=888893)", 9 * 2 * 888893),
            ("3P (P=592601)", 9 * 3 * 592601),
            ("72P (P=24697)", 9 * 72 * 24697),
            ("P^2 (P=1361), D=1 branch, w=0", 9 * 1361**2),
            ("P*P' (1373*1301), D=1 branch", 9 * 1301 * 1373),
            ("7P (P=253973), D=1 branch", 9 * 7 * 253973),
            ("7*11*13*17*19*23 *... D=1", 9 * 7 * 11 * 13 * 17 * 19 * 23 * 3),
            ("2P large (P=55555559)", 9 * 2 * 55555559),
            ("P*P' large (10007*10037), D=1", 9 * 10007 * 10037),
            ("P^2 large (P=10007), w=0", 9 * 10007**2),
        ]
        for lab, m in cases:
            assert m % 9 == 0 and m % 5 != 0
            ok = m > 16_000_000
            W = ceil(m / 12)  # positions a..a+W-1 are exactly those with 12(j-a) < m
            worst = 0
            nd = 0
            for Q, T in classes:
                for e in (1, -1):
                    xs = class_digits(m, Q, T, e, 2 if m < 10**8 else 1, rng)
                    for x in xs:
                        X = x ** 3
                        starts = ([rng.randrange(-m, m) for _ in range(6)] + [-W, -1, 0]) if m < 10**8 else [rng.randrange(-m, m), -W]
                        for a in starts:
                            r = first_collision(m, X, a, W)
                            if r is None:
                                print("NO COLLISION", lab, m, x, a)
                                continue
                            worst = max(worst, r[1] - a)
                        nd += 1
            print(f"{lab:38s} m={m:>11d} m/9={factor(m // 9)} >16e6:{ok} digits={nd:3d} worst first-collision j-a={worst} (W={W})",
                  flush=True)
    elif mode == "all":
        m = int(sys.argv[2]); Q = int(sys.argv[3]); T = int(sys.argv[4]); e = int(sys.argv[5])
        xs = class_digits(m, Q, T, e, 1, rng)
        W = ceil(m / 12)
        for x in xs:
            bad = all_starts(m, x ** 3, -m, m, W)
            print(f"all starts a in [-m,m): m={m} x={x} class=({Q},{T}) e={e} windows without collision: {bad}",
                  flush=True)

main()
