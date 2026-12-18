"""Referee C (pr88): controls from the definitions.  Exact ends J(x), K(x) by streaming the b-adic
digits (low ends) and the real digits (high ends) by long division, stopping at the first repeated
value among the forced digits; validated against brute-force expansions at small m.  Own code.
"""
import sys, random
from math import gcd, isqrt

CAP = 4_000_000          # stop streaming here (an end above CAP is reported as unresolved)


def low_digits(x, m, n):
    """first n b-adic digits (positions 0..n-1) of x^2/m^2 and of -x^3/m^3"""
    b = m + 1
    B2, B3 = m * m, m * m * m
    r2, r3 = x * x, -(x ** 3)
    for _ in range(n):
        d2 = r2 % b                 # m^2 = 1 mod b
        r2 = (r2 - d2 * B2) // b
        d3 = (-r3) % b              # m^3 = -1 mod b
        r3 = (r3 - d3 * B3) // b
        yield d2, d3


def high_digits(x, m, n):
    """digits 1..n after the point of (x/m)^2 and (x/m)^3"""
    b = m + 1
    B2, B3 = m * m, m * m * m
    r2, r3 = x * x, x ** 3
    for _ in range(n):
        r2 *= b; d2, r2 = divmod(r2, B2)
        r3 *= b; d3, r3 = divmod(r3, B3)
        yield d2, d3


def J(x, m, cap=CAP):
    seen = set()
    for p, (d2, d3) in enumerate(low_digits(x, m, cap)):
        if d2 in seen:
            return p
        seen.add(d2)
        if d3 in seen:
            return p
        seen.add(d3)
    return None


def K(x, m, cap=CAP):
    # forced digits for u: squares z2+1 .. u-3, cubes z3+1 .. u-4; K = max(7, first failing u - 1)
    sq, cu = [], []
    gen = high_digits(x, m, cap)
    first = next(gen)
    sq.append(first[0]); cu.append(first[1])
    second = next(gen); third = next(gen)
    sq += [second[0], third[0]]; cu += [second[1], third[1]]
    z2 = 1 if sq[0] == 0 else 0
    z3 = 0
    while z3 < 3 and cu[z3] == 0:
        z3 += 1
    assert z2 <= 1 and z3 <= 2
    seen = set()
    u = 0
    # positions are 1-based: sq[p-1] is digit p
    while True:
        u += 1
        ps, pc = u - 3, u - 4
        while len(sq) < max(ps, pc, 1):
            try:
                d2, d3 = next(gen)
            except StopIteration:
                return None
            sq.append(d2); cu.append(d3)
        for (p, z, arr) in ((ps, z2, sq), (pc, z3, cu)):
            if p >= z + 1:
                v = arr[p - 1]
                if v in seen:
                    return max(7, u - 1)
                seen.add(v)


# ---- validation against brute force at small m
def brute_low(x, m, n):
    b = m + 1
    mod = b ** n
    s = (x * x * pow(m * m, -1, mod)) % mod
    c = (-(x ** 3) * pow(m ** 3, -1, mod)) % mod
    return [((s // b ** k) % b, (c // b ** k) % b) for k in range(n)]


def brute_high(x, m, n):
    b = m + 1
    return [((x * x * b ** p // (m * m)) % b, (x ** 3 * b ** p // m ** 3) % b) for p in range(1, n + 1)]


def validate():
    cnt = 0
    for m in list(range(9, 80)) + [997, 1024, 3 ** 7, 4 * 1009]:
        for x in range(1, m):
            if m > 100 and x % 37:
                continue
            assert list(low_digits(x, m, 12)) == brute_low(x, m, 12)
            assert list(high_digits(x, m, 12)) == brute_high(x, m, 12)
            cnt += 1
    return cnt


def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        y = pow(a, d, n)
        if y in (1, n - 1):
            continue
        for _ in range(s - 1):
            y = y * y % n
            if y == n - 1:
                break
        else:
            return False
    return True


def prime_near(n, mod3=2):
    while not (is_prime(n) and n % 3 == mod3):
        n += 1
    return n


def cbrt_mod_p(a, p):
    # p = 2 mod 3: cubing is a bijection, inverse exponent (2p-1)/3
    return pow(a % p, (2 * p - 1) // 3, p)


def crt(r1, m1, r2, m2):
    g = gcd(m1, m2); assert g == 1
    return (r1 + m1 * ((r2 - r1) * pow(m1, -1, m2) % m2)) % (m1 * m2)


def run():
    print("validation: %d digits agree with brute force (low and high, 12 positions)" % validate(), flush=True)
    random.seed(20261218)
    P1 = prime_near(400_000_003)
    P2 = prime_near(5_000_011)
    P3 = prime_near(9_100_000_001)
    moduli = [("4P", 4 * P1), ("1008P", 1008 * P2), ("prime", P3)]
    worst_all = 0
    for name, m in moduli:
        assert m % 5 and m % 4 != 2 and 10 ** 9 <= m < 10 ** 10
        E = -(-m // 10)
        cases = []
        # units near +-1, +-2 modulo m/h, h | m, h <= 24, all reduced j (at most 6 per h)
        for h in range(1, 25):
            if m % h:
                continue
            N = m // h
            js = [j for j in range(0, h) if gcd(j, h) == 1 or h == 1][:6]
            for Zc in (1, -1, 2, -2):
                for j in js:
                    x = (Zc + j * N) % m
                    if 0 < x < m and gcd(x, m) == 1:
                        cases.append(("near%+d/h=%d" % (Zc, h), x))
        # units with x^3 = small (mod m) where a root is computable
        for tau in range(-60, 61):
            if tau == 0:
                continue
            if name == "prime":
                x = cbrt_mod_p(tau, m)
            elif name == "4P":
                if tau % 2 == 0:
                    continue
                x = crt(tau % 4, 4, cbrt_mod_p(tau, P1), P1)       # x^3 = x mod 4 for odd x
            else:
                continue
            if 0 < x < m and gcd(x, m) == 1:
                cases.append(("cube%+d" % tau, x))
        # random units
        while sum(1 for c in cases if c[0] == "random") < 60:
            x = random.randrange(1, m)
            if gcd(x, m) == 1:
                cases.append(("random", x))
        # non-units of the rows (4, Q, t) at m = 4P: Q x^3 = 4 m A +- 4t  (x = 2y; Q y^3 = +-t/2 mod 2P)
        if name == "4P":
            for Q in (1, 2, 3):
                for t in range(2, 17, 2):
                    for s in (1, -1):
                        if Q == 2 and (t // 2) % 2:
                            continue
                        yP = cbrt_mod_p(s * (t // 2) * pow(Q, -1, P1), P1)
                        for par in ((0, 1) if Q == 2 else ((Q * (t // 2)) % 2,)):
                            y = crt(par, 2, yP, P1)
                            x = (2 * y) % m
                            if x == 0 or x % P1 == 0:
                                continue
                            assert (Q * x ** 3 - s * 4 * t) % (4 * m) == 0 and gcd(x * x, m) == 4
                            cls = (Q, t) in ((1, 2), (1, 4), (2, 4))
                            cases.append(("row(4,%d,%d)%s" % (Q, t, " CLASS" if cls else ""), x))
        res = {}
        unresolved = []
        for kind, x in cases:
            for end, fn in (("J", J), ("K", K)):
                v = fn(x, m)
                if v is None:
                    unresolved.append((kind, x, end))
                    continue
                key = kind.split("/")[0] if kind.startswith("near") else kind
                if kind.startswith("cube"):
                    key = "cube"
                if kind.startswith("row") and "CLASS" not in kind:
                    key = "row-nonclass"
                if kind.startswith("row") and "CLASS" in kind:
                    key = "row-class"
                cur = res.get(key, (0, 0, None))
                res[key] = (cur[0] + 1, max(cur[1], v), (kind, x, end) if v >= cur[1] else cur[2])
                if not kind.endswith("CLASS"):
                    worst_all = max(worst_all, v / m)
                    assert v < E, (name, m, kind, x, end, v)
        print("m = %s = %d (E = %d): %d digits" % (name, m, E, len(cases)), flush=True)
        for key, (n, mx, arg) in sorted(res.items()):
            print("   %-14s %4d ends, longest %9d = %.6f m  (%s)" % (key, n, mx, mx / m, arg), flush=True)
        print("   unresolved (no repeat within %d positions): %s" % (CAP, unresolved), flush=True)
    print("longest non-class end / m over all moduli: %.6f (bar 0.1)" % worst_all)


if __name__ == "__main__":
    run()
